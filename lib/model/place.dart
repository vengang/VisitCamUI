class Place {
  int id;
  String name;
  String description;
  String location;
  double price;
  double rating;
  String image;

  Place({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.price,
    required this.rating,
    required this.image,
  });
}

List<Place> place = [
  Place(
    id: 1,
    name: "Angkor Wat",
    description:
        "Angkor Wat is the largest religious monument in the world and one of Cambodia's most iconic landmarks. Built in the early 12th century during the Khmer Empire, it was originally dedicated to the Hindu god Vishnu before becoming a Buddhist temple. Visitors from around the world come to admire its magnificent architecture, intricate stone carvings, and breathtaking sunrise views. As a UNESCO World Heritage Site, Angkor Wat represents Cambodia's rich cultural heritage and remains a symbol of the nation.",
    location: "Siem Reap",
    price: 37.0,
    rating: 4.8,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYGroN9forqbIuCMPpHMbykG-xggYg3flX3LYl8kXj2w&s=10",
  ),
  Place(
    id: 2,
    name: "Koh Rong Island",
    description:
        "Koh Rong Island is one of Cambodia's most beautiful tropical destinations, famous for its white sandy beaches, crystal-clear turquoise waters, and peaceful atmosphere. The island offers a wide range of activities, including snorkeling, scuba diving, kayaking, hiking through lush forests, and enjoying stunning sunsets along the coastline. At night, visitors can even experience the magical glow of bioluminescent plankton in the sea. Koh Rong is an ideal destination for travelers seeking both relaxation and adventure.",
    location: "Sihanoukville",
    price: 25.0,
    rating: 4.6,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvXpMqyST5nyu5dnm_M9MEa7DPntgkv05xYymmI1Jl-A&s=10",
  ),
  Place(
    id: 3,
    name: "Royal Palace",
    description:
        "The Royal Palace in Phnom Penh is the official residence of the King of Cambodia and one of the country's most important historical landmarks. Constructed in 1866, the palace complex features magnificent Khmer architecture, beautifully landscaped gardens, and several impressive buildings, including the famous Silver Pagoda, which houses priceless national treasures and Buddha statues decorated with gold and diamonds. Visitors can explore the palace grounds while learning about Cambodia's royal history, traditions, and cultural heritage.",
    location: "Phnom Penh",
    price: 10.0,
    rating: 4.5,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7IKtl24mCj6rK48KSmrMr_nvB6-B4TqM2SSwsPnR1pQ&s=10",
  ),
  Place(
    id: 4,
    name: "Bayon Temple",
    description:
        "Bayon Temple is famous for its massive stone faces carved into the towers, representing compassion and wisdom. Located in the heart of Angkor Thom, it was built in the late 12th century by King Jayavarman VII. The temple is a stunning example of Khmer architecture and offers visitors a mysterious and spiritual atmosphere.",
    location: "Siem Reap",
    price: 37.0,
    rating: 4.7,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtxFBaeWQdaUOYKs425bCM4tOaVggJHs36AkOfbUAknA&s=10",
  ),

  Place(
    id: 5,
    name: "Ta Prohm",
    description:
        "Ta Prohm is known for its ancient ruins intertwined with massive tree roots, creating a magical jungle-like appearance. The temple was left largely unrestored, giving visitors a sense of discovery and adventure, and it became globally famous after appearing in the Tomb Raider film.",
    location: "Siem Reap",
    price: 37.0,
    rating: 4.6,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-kJiHkh9q8aW53-2cwt0pPUsTGwM3cvw7lHhOwtIdVw&s=10",
  ),

  Place(
    id: 6,
    name: "Phnom Kulen National Park",
    description:
        "Phnom Kulen is a sacred mountain and national park known for waterfalls, ancient carvings in the riverbed, and spiritual significance. It is considered the birthplace of the Khmer Empire and is a popular destination for both nature lovers and pilgrims.",
    location: "Siem Reap",
    price: 20.0,
    rating: 4.5,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIoDAGLIaHx2dk5mE-R36AX8bLSkkf1Uz-bq5Vrf1vDCHtEv7hNTMtfnA&s=10",
  ),

  Place(
    id: 7,
    name: "Bokor Hill Station",
    description:
        "Bokor Hill Station is a historic French colonial resort area located in the mountains. It offers misty views, abandoned buildings, a church, and cool weather, making it a mysterious and atmospheric destination.",
    location: "Kampot",
    price: 15.0,
    rating: 4.4,
    image:
        "https://cdn.getyourguide.com/image/format=auto,fit=crop,gravity=auto,quality=60,width=400,height=265,dpr=2/tour_img/64b36fe1a5d66.jpeg",
  ),

  Place(
    id: 8,
    name: "Kampot River",
    description:
        "Kampot River is a peaceful destination known for its scenic views, kayaking, boat trips, and sunset cruises. The surrounding area is famous for pepper farms and a relaxed countryside vibe.",
    location: "Kampot",
    price: 12.0,
    rating: 4.5,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSlmUlc_V5DfxrLILfhD1g-EuTgHMuZdtsKvbgkD_MiXQ&s=10",
  ),

  Place(
    id: 9,
    name: "Tonle Sap Lake",
    description:
        "Tonle Sap Lake is the largest freshwater lake in Southeast Asia and a vital ecosystem for Cambodia. It is famous for floating villages, fishing communities, and unique seasonal water level changes.",
    location: "Siem Reap",
    price: 18.0,
    rating: 4.3,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnb_4zZ_1QAULf8BW9VpX_xxwg3u_FOmEKNoUWrioAKBqC3R7msc7VmkUH&s=10",
  ),

  Place(
    id: 10,
    name: "Wat Phnom",
    description:
        "Wat Phnom is a historic temple located on a small hill in Phnom Penh. It is considered the founding place of the capital city and is a popular spiritual site for locals and tourists.",
    location: "Phnom Penh",
    price: 2.0,
    rating: 4.2,
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGSqUhpnLmA6rTxjLwzwrLjNbejCU5VpQ0qgQPsL_P3w&s=10",
  ),
];
