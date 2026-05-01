let
  zen = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIv67+BSjUXyjl0aWeJYcpqe7MyghtZAszlsFugvj5Lc";
  users = [ zen ];

  lavender = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJoJ5uIjki/3AzHqYYgptjYqirox5qNi5TCajmX/c2jm";
  systems = [ lavender ];
in
{
  "userlogin.age".publicKeys = [ zen lavender ];
}