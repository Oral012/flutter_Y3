import 'package:flutter/material.dart';

import '../model/profile_tile_model.dart';

ProfileData ronanProfile = ProfileData(
  name: "Ronan",
  position: "Flutter Developer",
  avatarUrl: 'Homework/EXERCISE-3/assets/aang.webp',
  tiles: [
    TileData(icon: Icons.phone, title: "Phone Number", value: "+123 456 7890"),
    TileData(icon: Icons.location_on, title: "Address", value: "123 Cambodia"),
    TileData(icon: Icons.email, title: "Mail", value: "ronan.ogogr@cadt.edu"),
    TileData(icon: Icons.school, title: "University", value: "CADT"),
    TileData(icon: Icons.work, title: "Company", value: "Microsoft"),
    TileData(icon: Icons.language, title: "Website", value: "www.ronan.dev"),
    TileData(
      icon: Icons.link,
      title: "LinkedIn",
      value: "linkedin.com/in/ronan",
    ),
    TileData(icon: Icons.code, title: "GitHub", value: "github.com/ronan"),
    TileData(icon: Icons.favorite, title: "Hobby", value: "Mobile Development"),
    TileData(
      icon: Icons.sports_esports,
      title: "Favorite Game",
      value: "Valorant",
    ),
    TileData(icon: Icons.book, title: "Major", value: "Computer Science"),
    TileData(
      icon: Icons.access_time,
      title: "Working Hours",
      value: "9:00 AM - 6:00 PM",
    ),
  ],
);
