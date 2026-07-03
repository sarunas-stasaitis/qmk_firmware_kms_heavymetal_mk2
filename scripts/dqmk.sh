SCRIPT_DIR=$(dirname "$0")
WORK_DIR=$(realpath $SCRIPT_DIR/..)

docker run --rm --privileged -it -w /work -v $WORK_DIR:/work -v /dev:/dev qmk "$@"