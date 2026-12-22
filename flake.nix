{
  outputs = _: {
    age = {
      fallback = ./age/fallback.pub;
    };

    ssh = {
      fallback = ./ssh/fallback.pub;
      yubikey.piv-agent.touch-policy = {
        always = ./ssh/yubikey-15892608/piv-agent/touch-policy/always.pub;
        cached = ./ssh/yubikey-15892608/piv-agent/touch-policy/cached.pub;
        never = ./ssh/yubikey-15892608/piv-agent/touch-policy/never.pub;
      };
    };
  };
}
