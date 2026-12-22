{
  outputs = _: {
    age = {
      fallback = ./age/fallback.pub;
      yubikey = {
        recipient = ./age/yubikey-15892608/recipient.pub;
        identity = ./age/yubikey-15892608/identity.txt;
      };
    };

    ssh = {
      fallback = ./ssh/fallback.pub;
      yubikey = {
        interactive = ./ssh/yubikey-15892608/interactive.pub;
        unattended = ./ssh/yubikey-15892608/unattended.pub;
        piv-agent.touch-policy = {
          always = ./ssh/yubikey-15892608/piv-agent/touch-policy/always.pub;
          cached = ./ssh/yubikey-15892608/piv-agent/touch-policy/cached.pub;
          never = ./ssh/yubikey-15892608/piv-agent/touch-policy/never.pub;
        };
      };
    };
  };
}
