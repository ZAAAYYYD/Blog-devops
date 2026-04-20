db = db.getSiblingDB("blog_db");

db.createCollection("posts", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["titre", "auteur", "vues"],
      properties: {
        titre: { bsonType: "string" },
        auteur: { bsonType: "string" },
        vues: { bsonType: "int" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.posts.insertMany([
  { titre: "Lucid Dream", auteur: "Juice Wrld", vues: NumberInt(120) },
  { titre: "Make no sense", auteur: "NBA Youngboy", vues: NumberInt(85) },
  { titre: "All Eyez on Me", auteur: "Tupac Shakur", vues: NumberInt(200) },
  { titre: "God's Plan", auteur: "Drake", vues: NumberInt(150) },
  { titre: "Sicko Mode", auteur: "Travis Scott", vues: NumberInt(95) }
]);

print("OK: " + db.posts.countDocuments() + " posts inseres dans blog_db.posts");
