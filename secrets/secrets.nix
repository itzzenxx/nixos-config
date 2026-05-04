let
  zen = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIv67+BSjUXyjl0aWeJYcpqe7MyghtZAszlsFugvj5Lc";
  users = [ zen ];

  lavender = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJoJ5uIjki/3AzHqYYgptjYqirox5qNi5TCajmX/c2jm";
  lulu = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDIa1H64FS6YKJHFZeF1wiuY8Uw5b6eu7i/mwPW3M1Aw";
  systems = [
    lavender
    lulu
  ];
in
{
  "userlogin.age".publicKeys = [
    zen
    lavender
    lulu
  ];
  "yubikey.age".publicKeys = [
    zen
    lavender
    lulu
  ];
}
