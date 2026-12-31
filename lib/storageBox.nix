let
  host = "u651371.your-storagebox.de";
  user = "u651371";
  port = 23;
in {
  rclone = {home}: {
    storage-box-1.config = {
      type = "sftp";
      inherit host user port;
      shell_type = "unix";
      md5sum_command = "md5sum";
      sha1sum_command = "sha1sum";
      known_hosts_file = "${home}/.ssh/known_hosts";
    };
  };
  ssh."storage-box-1" = {
    hostname = host;
    inherit user port;
  };
}
