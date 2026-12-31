{
  devices = {
    apollo = "A5C4DCA-U7T5ATE-RIVNQGP-VQ7Y2FZ-MBQVS4D-ZH2EB4Y-G7DN3AX-PEWDCQG";
    cronos = "CR6QVXF-YNSCNSC-RJ5US2I-NAOXHVY-XUPWAY6-YQ6HFBF-VUOYM5N-ZZJ32AB";
    themisto = "BAFX2ML-AQNMQLM-QESOJV3-SXQJ5KA-4UJEASS-EJJKIX7-X2WLXKV-RP3PYA7";
    hades = "VQKWFDA-UJ5WEJU-IGGQSIG-YPJH3CL-PLXJOHZ-CQA3JNP-D24GAQB-52VFBQH";
  };

  folders = {
    keepass = {
      id = "keepass";
      label = "Keepass";
      devices = ["apollo" "cronos" "themisto" "hades"];
    };
    themisto-backup = {
      id = "seedvaultandroidbackup";
      label = "themisto-backup";
      devices = ["cronos" "themisto"];
    };
    hades-backup = {
      id = "hades-backup";
      label = "hades-backup";
      devices = ["cronos" "hades"];
    };
    varios = {
      id = "wx5lw-r4yov";
      label = "Varios";
      devices = ["apollo" "cronos" "themisto" "hades"];
      versioning = {
        type = "trashcan";
        params = {
          cleanoutDays = "30";
          maxSize = "0";
        };
      };
    };
  };
}
