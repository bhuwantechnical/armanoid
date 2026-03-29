FROM ros:humble

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    python3-colcon-common-extensions \
    python3-rosdep \
    python3-vcstool \
    git \
    nano \
    build-essential \
    gazebo \
    ros-humble-ros-gz \
    ros-humble-ros-gz-sim \
    ros-humble-ros-gz-bridge \
    ros-humble-gazebo-ros-pkgs \
    ros-humble-xacro \
    ros-humble-joint-state-publisher \
    ros-humble-robot-state-publisher \
    ros-humble-rviz2 \
    && rm -rf /var/lib/apt/lists/*

RUN apt update && apt install -y \
    ros-humble-joint-state-publisher-gui \
    && rm -rf /var/lib/apt/lists/*

RUN apt update && apt install -y \
    x11-apps \
    && rm -rf /var/lib/apt/lists/*

RUN apt update && apt install -y \
        ros-humble-controller-manager \
            ros-humble-gz-ros2-control \
            ros-humble-joint-trajectory-controller \
            ros-humble-rqt-joint-trajectory-controller \
            mesa-utils \
        && rm -rf /var/lib/apt/lists/*

RUN apt update && apt install -y \
        ros-humble-rqt-publisher \
        ros-humble-topic-tools \
        ros-humble-moveit \
        && rm -rf /var/lib/apt/lists/*
    
# Init rosdep
RUN rosdep init || true && rosdep update

# Workspace root
WORKDIR /ros_ws

# Auto-source ROS + workspace (if exists)
RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc && \
    echo "if [ -f /ros_ws/install/setup.bash ]; then source /ros_ws/install/setup.bash; fi" >> ~/.bashrc

CMD ["bash"]
