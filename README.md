## Overview

This project contains a collection of Docker Compose environments for setting up various data platform configurations locally. It is designed to help developers and data engineers quickly spin up and test different data platform components and integrations on their local machines.

Launch production-like data platform environments locally using Docker Compose.
Pick a stack (e.g., clickhouse+airflow+dbt, hadoop+airflow+spark, ceph+airflow+dask, etc.), bring your own project code under src/, and iterate fast.

## Features

- Multiple Docker Compose setups for different data platform scenarios
- Application-specific configuration files for easy customization
- Simple scripts and commands to verify service health and connectivity
- Modular structure for adding or modifying services as needed

## Getting Started

1. **Clone the repository:**
    ```sh
    git clone <repository-url>
    cd <project-directory>
    ```

2. **Choose an environment:**
    - Browse the available Docker Compose files.
    - Select the setup that matches your requirements.

3. **Start the environment:**
    ```sh
        docker compose -f ./airflow-dbt-clickhouse-nyc.docker-compose.yaml \
          --profile "clickhouse" \
          --profile "airflow" \
          --profile "dbt" \
          up -d --scale airflow-worker=2
    ```

    - Use `--scale` to spin up multiple instances of a service (e.g., scale out Airflow workers).

4. **Check service status:**
    - Use the provided scripts or commands to verify that all services are running as expected.

    For example, to check the status of ZooKeeper (or ClickHouse Keeper) nodes, you can run the following command on each keeper node to display the server state and connection count:

    ```sh
    exec 3<>/dev/tcp/127.0.0.1/9181 && echo mntr >&3 && cat <&3 | egrep 'zk_server_state|zk_num_alive_connections'
    ```

    - `zk_server_state` should show one leader and the rest as followers.
    - `zk_num_alive_connections` shows the number of connected clients.

## Configuration

- Application-specific configuration files are located in the `configs/` directory.
- You can customize these files to match your local development needs.

## Build Your Project or Use Existing Examples

You can build your own projects by placing your code in the `src/` folder and leveraging the provided stack. Alternatively, explore and use existing example projects, such as [airflow-dbt-clickhouse-nyc](https://github.com/chelgd/airflow-dbt-clickhouse-nyc), to get started quickly.

## Contributing

Contributions are welcome! Please open issues or submit pull requests for improvements or new environment setups.

## License

This project is licensed under the MIT License.