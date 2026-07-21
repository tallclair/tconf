# TConf

Tim's dotfile configuration repository, managed via **chezmoi**.

## Installation & Setup

1. Clone the repository to `~/tconf`:

   ```sh
   git clone https://github.com/tallclair/tconf.git ~/tconf
   ```

2. (Optional) Clone the private configurations.

3. Initialize and apply configurations using chezmoi:

   ```sh
   # This will prompt for the environment type (personal or work)
   # and permanently configure chezmoi to use ~/tconf/chezmoi as the source.
   chezmoi init --apply --source ~/tconf/chezmoi
   ```

