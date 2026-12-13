{ ... }: {
  services.xserver.videoDrivers = [ "nvidia" ];

  boot.kernelParams = [
    "nvidia.NVreg_EnableGpuFirmware=0"
    "pcie_aspm=off"
  ];

  # Expose Bluetooth battery information while keeping fast-connect mode off.
  hardware.bluetooth.settings.General = {
    Experimental = true;
    FastConnectable = false;
  };

  # The RTL8761BU in the TP-Link UB500 loses Bluetooth audio packets when
  # runtime power management suspends the adapter.
  boot.extraModprobeConfig = ''
    options btusb enable_autosuspend=0
  '';

  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="2357", ATTR{idProduct}=="0604", TEST=="power/control", ATTR{power/control}="on"
  '';

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
