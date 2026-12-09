{
  description = "My collection of Nix flake templates";

  outputs = { self }: {

    templates = {
      comppro = {
        path = ./comppro;
        description = "Competitive Programming";
      };

      crf = {
        path = ./ctf;
        description = "CTF";
      };

      lean = {
        path = ./lean;
        description = "Lean";
      };

      latex = {
        path = ./latex;
        description = "LaTeX";
      };

      latex = {
        path = ./qulacs;
        description = "Qulacs";
      };
    };
  };
}
