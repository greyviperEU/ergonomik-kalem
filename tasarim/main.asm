partdown 3
assembly "Ergonomik kalem" {
  use front = part("on_govde.part")
  use sleeve = part("kilif.part")
  use barrel = part("arka_govde.part")
  use button = part("dugme.part")
  use clip = part("klips.part")
  use refill = part("yedek_uc.part")
  use spring = part("yay.part")

  joint sleeve_fit = fixed(front.base, sleeve.base, same_way: true)
  joint barrel_lock = fixed(front.base, barrel.base, same_way: true)
  joint clip_fit = fixed(barrel.base, clip.base, same_way: true)
  // Yazma: 0 mm ve 50 derece. Kapalı: 6 mm ve 0 derece.
  joint press = cylindrical(barrel.base, button.base, same_way: true, limit: 0..50 deg, limit_z: -1.2..6 mm, at: 50 deg, at_z: 0 mm)
  joint ink = prismatic(barrel.base, refill.base, same_way: true, follows: press.z, ratio: 1)
  joint spring_seat = fixed(front.base, spring.base, same_way: true)

  pose yazma = [press: 50 deg, press.z: 0 mm]
  pose kapali = [press: 0 deg, press.z: 6 mm]
  check no_collisions(sweep: [])
}
