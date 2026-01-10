#ifndef DRONEBRIDGE_H
#define DRONEBRIDGE_H

#include <QObject>
#include <optional>
#include <zenoh.hxx>
#include <imageprovider.h>
#include <QJsonDocument>
#include <QJsonObject>
#include <CSVWriter.h>

class DroneBridge : public QObject
{
    Q_OBJECT
    Q_PROPERTY(double batteryPercent READ batteryPercent  NOTIFY dataChanged )
    Q_PROPERTY(double altitude READ altitude   NOTIFY dataChanged)
    Q_PROPERTY(double roll READ roll   NOTIFY dataChanged)
    Q_PROPERTY(double pitch READ pitch   NOTIFY dataChanged)
    Q_PROPERTY(double yaw READ yaw   NOTIFY dataChanged)
    Q_PROPERTY(double rollVelocity READ rollVelocity  NOTIFY dataChanged)
    Q_PROPERTY(double pitchVelocity READ pitchVelocity  NOTIFY  dataChanged)
    Q_PROPERTY(double yawVelocity READ yawVelocity   NOTIFY dataChanged)
    Q_PROPERTY(double frontLeftSpeed READ frontLeftSpeed NOTIFY dataChanged )
    Q_PROPERTY(double frontRightSpeed READ frontRightSpeed  NOTIFY dataChanged )
    Q_PROPERTY(double rearLeftSpeed READ rearLeftSpeed NOTIFY dataChanged )
    Q_PROPERTY(double rearRightSpeed READ rearRightSpeed  NOTIFY dataChanged )
    Q_PROPERTY(double targetAltitude READ targetAltitude  NOTIFY dataChanged )
    Q_PROPERTY(double x READ x NOTIFY dataChanged)
    Q_PROPERTY(double y READ y NOTIFY dataChanged)

public:
    explicit DroneBridge(QObject *parent = nullptr,   ImageProvider *image_provider = nullptr);

    double yawVelocity() const;

    double roll() const;

    double altitude() const;

    double pitch() const;

    double yaw() const;

    double rollVelocity() const;

    double pitchVelocity() const;

    double frontLeftSpeed() const;

    double frontRightSpeed() const;

    double rearLeftSpeed() const;

    double rearRightSpeed() const;

    Q_INVOKABLE void moveForward();
    Q_INVOKABLE void moveBackward();
    Q_INVOKABLE void turnRight();
    Q_INVOKABLE void turnLeft();
    Q_INVOKABLE void strafeRight();
    Q_INVOKABLE void strafeLeft();
    Q_INVOKABLE void increaseTargetAltitude();
    Q_INVOKABLE void decreaseTargetAltitude();
    Q_INVOKABLE void publish_cmd();

    double targetAltitude() const;

    double batteryPercent() const;

    double x() const;

    double y() const;

signals:
    void dataChanged();
    void imageReceived();


private:
    ImageProvider *image_provider;
    std::unique_ptr<zenoh::Session> session;
    std::optional<zenoh::Subscriber<void>> sub_telemetry;
    std::optional<zenoh::Subscriber<void>> sub_camera;
    std::optional<zenoh::Publisher> pub_cmd;

    double m_yawVelocity = 0.0;
    double m_roll = 0.0;
    double m_altitude = 0.0;
    double m_pitch = 0.0;
    double m_yaw = 0.0;
    double m_rollVelocity = 0.0;
    double m_pitchVelocity = 0.0;
    double m_frontLeftSpeed = 0.0;
    double m_frontRightSpeed = 0.0;
    double m_rearLeftSpeed = 0.0;
    double m_rearRightSpeed = 0.0;


    bool m_moveForward = false;
    bool m_moveBackward = false;
    bool m_turnRight = false;
    bool m_turnLeft = false;
    bool m_strafeRight = false;
    bool m_strafeLeft = false;
    bool m_increaseTargetAltitude = false;
    bool m_decreaseTargetAltitude = false;



    double m_targetAltitude;
    double m_batteryPercent;
    double m_x;
    double m_y;

    CSVWriter m_csv;
};

#endif // DRONEBRIDGE_H
