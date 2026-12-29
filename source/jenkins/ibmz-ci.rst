.. _ibmzci:

IBM-Z CI
========

This documentation covers the infrastructure which powers https://ibmz-ci.osuosl.org/ and how to use it.

Overview
--------

The IBM-Z CI cluster consists of the following components:

- Jenkins node

  - This node does not run any jobs locally, however it does connect to other worker nodes.
  - Its authentication uses Github OAuth

- Docker worker nodes

  - Two nodes run on s390x virtual machines hosted at `Marist College`_

.. _Marist College: http://www.marist.edu/

.. _ibmz_ci_docker_limits:

Limits on the Docker Worker Nodes
---------------------------------

The Docker worker nodes refuse any Docker request that asks for more than a normal build container needs, so a job
cannot take over the node it runs on. A job that makes one of these requests fails with an authorization error from
Docker.

These are not allowed:

- Privileged containers, and running Docker inside a build
- Containers that run as anything but the Jenkins agent's own numeric ``uid:gid``, or with no user set. A Jenkins
  Docker agent sets this for you; in your own ``docker run`` use ``-u "$(id -u):$(id -g)"``
- Extra groups (``--group-add``)
- Sharing the node's process, network, IPC or UTS namespaces, and adding capabilities, devices or kernel settings
- Mounting node directories other than the job workspace directories. The shared ``ccache`` volume is the only
  other volume allowed
- Building images with ``docker build`` or ``docker buildx``
- ``docker login``, ``docker push``, ``docker cp`` and ``docker commit``

These work as before:

- Pulling images and running containers as the Jenkins agent's ``uid:gid``
- Mounting the job workspace directories into the container
- Using the shared ``ccache`` volume

Creating a Jenkins Job with Docker on IBM-Z CI
----------------------------------------------

Go to the IBM-Z Jenkins dashboard at https://ibmz-ci.osuosl.org and follow the :ref:`jenkins_docker` documentation.
