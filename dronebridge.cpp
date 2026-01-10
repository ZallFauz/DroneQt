#include "dronebridge.h"
#include <icecream.hpp>
#include <QImage>

DroneBridge::DroneBridge(QObject *parent, ImageProvider* image_provider)
    : QObject{parent}, image_provider(image_provider)
{
    auto config = zenoh::Config::create_default();

    session = std::make_unique<zenoh::Session>(zenoh::Session::open(std::move(config)));

    auto telemetry_handler = [this](const zenoh::Sample &sample)
    {
        auto  payload =  sample .get_payload().as_string();
        QJsonDocument doc = QJsonDocument::fromJson(QString::fromStdString(payload).toUtf8());
        if(not doc.isNull() and doc.isObject()){
            this->m_x = doc["x"].toDouble();
            this->m_y = doc["y"].toDouble();
            this->m_altitude = doc["altitude"].toDouble();
            this->m_roll = doc["roll"].toDouble() * 180 / M_PI;
            this->m_pitch = doc["pitch"].toDouble() * 180 / M_PI;
            this->m_yaw = doc["yaw"].toDouble() * 180/M_PI;
            this->m_rollVelocity = doc["roll_velocity"].toDouble() * 180/M_PI;
            this->m_pitchVelocity = doc["pitch_velocity"].toDouble() * 180/M_PI;
            this->m_yawVelocity = doc["yaw_velocity"].toDouble() * 180/M_PI;
            this->m_frontLeftSpeed = doc["fl_speed"].toDouble();
            this->m_frontRightSpeed = doc["fr_speed"].toDouble();
            this->m_rearLeftSpeed = doc["rl_speed"].toDouble();
            this->m_rearRightSpeed = doc["rr_speed"].toDouble();
            this->m_targetAltitude = doc["target_altitude"].toDouble();
            this->m_batteryPercent = doc["battery_percent"].toDouble();

            double time = doc["time"].toDouble();

            m_csv.newRow() << m_altitude <<  std::chrono::system_clock::now().time_since_epoch().count();
            if(time > 30)
            {
                m_csv.writeToFile("data.csv");
            }




            emit this->dataChanged();
        }

    };
    sub_telemetry = session->declare_subscriber(zenoh::KeyExpr("drone/telemetry"), telemetry_handler, zenoh::closures::none);

    auto camera_handler = [this](const zenoh::Sample &sample)
    {
        QImage image(QImage::fromData(sample.get_payload().as_vector()));
        this->image_provider->updateImage(image);
        emit this->imageReceived();
    };
    sub_camera = session->declare_subscriber(zenoh::KeyExpr("drone/camera"), camera_handler, zenoh::closures::none);

    pub_cmd =session->declare_publisher(zenoh::KeyExpr("drone/cmd"));

}

void DroneBridge::publish_cmd()
{
    QJsonObject obj;
    obj["move_forward"] = m_moveForward;
    obj["move_backward"] = m_moveBackward;
    obj["turn_right"] = m_turnRight;
    obj["turn_left"] = m_turnLeft;
    obj["strafe_right"] = m_strafeRight;
    obj["strafe_left"] = m_strafeLeft;
    obj["increase_target_altitude"] = m_increaseTargetAltitude;
    obj["decrease_target_altitude"] = m_decreaseTargetAltitude;

    QJsonDocument doc(obj);
    this->pub_cmd->put(doc.toJson(QJsonDocument::Compact).toStdString());

    m_moveForward = 0;
    m_moveBackward = 0;
    m_turnRight = 0;
    m_turnLeft = 0;
    m_strafeRight = 0;
    m_strafeLeft = 0;
    m_increaseTargetAltitude = 0;
    m_decreaseTargetAltitude = 0;
}

double DroneBridge::yawVelocity() const
{
    return m_yawVelocity;
}

double DroneBridge::roll() const
{
    return m_roll;
}

double DroneBridge::altitude() const
{
    return m_altitude;
}

double DroneBridge::pitch() const
{
    return m_pitch;
}

double DroneBridge::yaw() const
{
    return m_yaw;
}

double DroneBridge::rollVelocity() const
{
    return m_rollVelocity;
}

double DroneBridge::pitchVelocity() const
{
    return m_pitchVelocity;
}

double DroneBridge::frontLeftSpeed() const
{
    return m_frontLeftSpeed;
}

double DroneBridge::frontRightSpeed() const
{
    return m_frontRightSpeed;
}

double DroneBridge::rearLeftSpeed() const
{
    return m_rearLeftSpeed;
}

double DroneBridge::rearRightSpeed() const
{
    return m_rearRightSpeed;
}

void DroneBridge::moveForward()
{
    m_moveForward = 1;
}

void DroneBridge::moveBackward()
{
    m_moveBackward = 1;
}

void DroneBridge::turnRight()
{
    m_turnRight =1;
}

void DroneBridge::turnLeft()
{
    m_turnLeft =1;
}

void DroneBridge::strafeRight()
{
    m_strafeRight =1 ;
}

void DroneBridge::strafeLeft()
{
    m_strafeLeft = 1;
}

void DroneBridge::increaseTargetAltitude()
{
    m_increaseTargetAltitude = 1;
}

void DroneBridge::decreaseTargetAltitude()
{
    m_decreaseTargetAltitude = 1;
}

double DroneBridge::targetAltitude() const
{
    return m_targetAltitude;
}

double DroneBridge::batteryPercent() const
{
    return m_batteryPercent;
}

double DroneBridge::x() const
{
    return m_x;
}

double DroneBridge::y() const
{
    return m_y;
}
