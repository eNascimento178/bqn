⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Degree_of_separation⟩ ← •Import "relative_distance.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Direct parent-child relation"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟨"Vera", ⟨"Tomoko"⟩⟩, ⟨"Tomoko", ⟨"Aditi"⟩⟩⟩ Degree_of_separation ⟨"Vera", "Tomoko"⟩}
  }
  {
    description ⇐ "Sibling relationship"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ⟨⟨"Dalia", ⟨"Olga", "Yassin"⟩⟩⟩ Degree_of_separation ⟨"Olga", "Yassin"⟩}
  }
  {
    description ⇐ "Two degrees of separation, grandchild"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual ⟨⟨"Khadija", ⟨"Mateo"⟩⟩, ⟨"Mateo", ⟨"Rami"⟩⟩⟩ Degree_of_separation ⟨"Khadija", "Rami"⟩}
  }
  {
    description ⇐ "Unrelated individuals"
    Test ⇐ {𝕊 ·: @ assert.ShouldEqual ⟨⟨"Priya", ⟨"Rami"⟩⟩, ⟨"Kaito", ⟨"Elif"⟩⟩⟩ Degree_of_separation ⟨"Priya", "Kaito"⟩}
  }
  {
    description ⇐ "Complex graph, cousins"
    Test ⇐ {𝕊 ·: 9 assert.ShouldEqual ⟨⟨"Aiko", ⟨"Bao", "Carlos"⟩⟩, ⟨"Bao", ⟨"Dalia", "Elias"⟩⟩, ⟨"Carlos", ⟨"Fatima", "Gustavo"⟩⟩, ⟨"Dalia", ⟨"Hassan", "Isla"⟩⟩, ⟨"Elias", ⟨"Javier"⟩⟩, ⟨"Fatima", ⟨"Khadija", "Liam"⟩⟩, ⟨"Gustavo", ⟨"Mina"⟩⟩, ⟨"Hassan", ⟨"Noah", "Olga"⟩⟩, ⟨"Isla", ⟨"Pedro"⟩⟩, ⟨"Javier", ⟨"Quynh", "Ravi"⟩⟩, ⟨"Khadija", ⟨"Sofia"⟩⟩, ⟨"Liam", ⟨"Tariq", "Uma"⟩⟩, ⟨"Mina", ⟨"Viktor", "Wang"⟩⟩, ⟨"Noah", ⟨"Xiomara"⟩⟩, ⟨"Olga", ⟨"Yuki"⟩⟩, ⟨"Pedro", ⟨"Zane", "Aditi"⟩⟩, ⟨"Quynh", ⟨"Boris"⟩⟩, ⟨"Ravi", ⟨"Celine"⟩⟩, ⟨"Sofia", ⟨"Diego", "Elif"⟩⟩, ⟨"Tariq", ⟨"Farah"⟩⟩, ⟨"Uma", ⟨"Giorgio"⟩⟩, ⟨"Viktor", ⟨"Hana", "Ian"⟩⟩, ⟨"Wang", ⟨"Jing"⟩⟩, ⟨"Xiomara", ⟨"Kaito"⟩⟩, ⟨"Yuki", ⟨"Leila"⟩⟩, ⟨"Zane", ⟨"Mateo"⟩⟩, ⟨"Aditi", ⟨"Nia"⟩⟩, ⟨"Boris", ⟨"Oscar"⟩⟩, ⟨"Celine", ⟨"Priya"⟩⟩, ⟨"Diego", ⟨"Qi"⟩⟩, ⟨"Elif", ⟨"Rami"⟩⟩, ⟨"Farah", ⟨"Sven"⟩⟩, ⟨"Giorgio", ⟨"Tomoko"⟩⟩, ⟨"Hana", ⟨"Umar"⟩⟩, ⟨"Ian", ⟨"Vera"⟩⟩, ⟨"Jing", ⟨"Wyatt"⟩⟩, ⟨"Kaito", ⟨"Xia"⟩⟩, ⟨"Leila", ⟨"Yassin"⟩⟩, ⟨"Mateo", ⟨"Zara"⟩⟩, ⟨"Nia", ⟨"Antonio"⟩⟩, ⟨"Oscar", ⟨"Bianca"⟩⟩, ⟨"Priya", ⟨"Cai"⟩⟩, ⟨"Qi", ⟨"Dimitri"⟩⟩, ⟨"Rami", ⟨"Ewa"⟩⟩, ⟨"Sven", ⟨"Fabio"⟩⟩, ⟨"Tomoko", ⟨"Gabriela"⟩⟩, ⟨"Umar", ⟨"Helena"⟩⟩, ⟨"Vera", ⟨"Igor"⟩⟩, ⟨"Wyatt", ⟨"Jun"⟩⟩, ⟨"Xia", ⟨"Kim"⟩⟩, ⟨"Yassin", ⟨"Lucia"⟩⟩, ⟨"Zara", ⟨"Mohammed"⟩⟩⟩ Degree_of_separation ⟨"Dimitri", "Fabio"⟩}
  }
  {
    description ⇐ "Complex graph, no shortcut, far removed nephew"
    Test ⇐ {𝕊 ·: 14 assert.ShouldEqual ⟨⟨"Aiko", ⟨"Bao", "Carlos"⟩⟩, ⟨"Bao", ⟨"Dalia", "Elias"⟩⟩, ⟨"Carlos", ⟨"Fatima", "Gustavo"⟩⟩, ⟨"Dalia", ⟨"Hassan", "Isla"⟩⟩, ⟨"Elias", ⟨"Javier"⟩⟩, ⟨"Fatima", ⟨"Khadija", "Liam"⟩⟩, ⟨"Gustavo", ⟨"Mina"⟩⟩, ⟨"Hassan", ⟨"Noah", "Olga"⟩⟩, ⟨"Isla", ⟨"Pedro"⟩⟩, ⟨"Javier", ⟨"Quynh", "Ravi"⟩⟩, ⟨"Khadija", ⟨"Sofia"⟩⟩, ⟨"Liam", ⟨"Tariq", "Uma"⟩⟩, ⟨"Mina", ⟨"Viktor", "Wang"⟩⟩, ⟨"Noah", ⟨"Xiomara"⟩⟩, ⟨"Olga", ⟨"Yuki"⟩⟩, ⟨"Pedro", ⟨"Zane", "Aditi"⟩⟩, ⟨"Quynh", ⟨"Boris"⟩⟩, ⟨"Ravi", ⟨"Celine"⟩⟩, ⟨"Sofia", ⟨"Diego", "Elif"⟩⟩, ⟨"Tariq", ⟨"Farah"⟩⟩, ⟨"Uma", ⟨"Giorgio"⟩⟩, ⟨"Viktor", ⟨"Hana", "Ian"⟩⟩, ⟨"Wang", ⟨"Jing"⟩⟩, ⟨"Xiomara", ⟨"Kaito"⟩⟩, ⟨"Yuki", ⟨"Leila"⟩⟩, ⟨"Zane", ⟨"Mateo"⟩⟩, ⟨"Aditi", ⟨"Nia"⟩⟩, ⟨"Boris", ⟨"Oscar"⟩⟩, ⟨"Celine", ⟨"Priya"⟩⟩, ⟨"Diego", ⟨"Qi"⟩⟩, ⟨"Elif", ⟨"Rami"⟩⟩, ⟨"Farah", ⟨"Sven"⟩⟩, ⟨"Giorgio", ⟨"Tomoko"⟩⟩, ⟨"Hana", ⟨"Umar"⟩⟩, ⟨"Ian", ⟨"Vera"⟩⟩, ⟨"Jing", ⟨"Wyatt"⟩⟩, ⟨"Kaito", ⟨"Xia"⟩⟩, ⟨"Leila", ⟨"Yassin"⟩⟩, ⟨"Mateo", ⟨"Zara"⟩⟩, ⟨"Nia", ⟨"Antonio"⟩⟩, ⟨"Oscar", ⟨"Bianca"⟩⟩, ⟨"Priya", ⟨"Cai"⟩⟩, ⟨"Qi", ⟨"Dimitri"⟩⟩, ⟨"Rami", ⟨"Ewa"⟩⟩, ⟨"Sven", ⟨"Fabio"⟩⟩, ⟨"Tomoko", ⟨"Gabriela"⟩⟩, ⟨"Umar", ⟨"Helena"⟩⟩, ⟨"Vera", ⟨"Igor"⟩⟩, ⟨"Wyatt", ⟨"Jun"⟩⟩, ⟨"Xia", ⟨"Kim"⟩⟩, ⟨"Yassin", ⟨"Lucia"⟩⟩, ⟨"Zara", ⟨"Mohammed"⟩⟩⟩ Degree_of_separation ⟨"Lucia", "Jun"⟩}
  }
  {
    description ⇐ "Complex graph, some shortcuts, cross-down and cross-up, cousins several times removed, with unrelated family tree"
    Test ⇐ {𝕊 ·: 12 assert.ShouldEqual ⟨⟨"Aiko", ⟨"Bao", "Carlos"⟩⟩, ⟨"Bao", ⟨"Dalia"⟩⟩, ⟨"Carlos", ⟨"Fatima", "Gustavo"⟩⟩, ⟨"Dalia", ⟨"Hassan", "Isla"⟩⟩, ⟨"Fatima", ⟨"Khadija", "Liam"⟩⟩, ⟨"Gustavo", ⟨"Mina"⟩⟩, ⟨"Hassan", ⟨"Noah", "Olga"⟩⟩, ⟨"Isla", ⟨"Pedro"⟩⟩, ⟨"Javier", ⟨"Quynh", "Ravi"⟩⟩, ⟨"Khadija", ⟨"Sofia"⟩⟩, ⟨"Liam", ⟨"Tariq", "Uma"⟩⟩, ⟨"Mina", ⟨"Viktor", "Wang"⟩⟩, ⟨"Noah", ⟨"Xiomara"⟩⟩, ⟨"Olga", ⟨"Yuki"⟩⟩, ⟨"Pedro", ⟨"Zane", "Aditi"⟩⟩, ⟨"Quynh", ⟨"Boris"⟩⟩, ⟨"Ravi", ⟨"Celine"⟩⟩, ⟨"Sofia", ⟨"Diego", "Elif"⟩⟩, ⟨"Tariq", ⟨"Farah"⟩⟩, ⟨"Uma", ⟨"Giorgio"⟩⟩, ⟨"Viktor", ⟨"Hana", "Ian"⟩⟩, ⟨"Wang", ⟨"Jing"⟩⟩, ⟨"Xiomara", ⟨"Kaito"⟩⟩, ⟨"Yuki", ⟨"Leila"⟩⟩, ⟨"Zane", ⟨"Mateo"⟩⟩, ⟨"Aditi", ⟨"Nia"⟩⟩, ⟨"Boris", ⟨"Oscar"⟩⟩, ⟨"Celine", ⟨"Priya"⟩⟩, ⟨"Diego", ⟨"Qi"⟩⟩, ⟨"Elif", ⟨"Rami"⟩⟩, ⟨"Farah", ⟨"Sven"⟩⟩, ⟨"Giorgio", ⟨"Tomoko"⟩⟩, ⟨"Hana", ⟨"Umar"⟩⟩, ⟨"Ian", ⟨"Vera"⟩⟩, ⟨"Jing", ⟨"Wyatt"⟩⟩, ⟨"Kaito", ⟨"Xia"⟩⟩, ⟨"Leila", ⟨"Yassin"⟩⟩, ⟨"Mateo", ⟨"Zara"⟩⟩, ⟨"Nia", ⟨"Antonio"⟩⟩, ⟨"Oscar", ⟨"Bianca"⟩⟩, ⟨"Priya", ⟨"Cai"⟩⟩, ⟨"Qi", ⟨"Dimitri"⟩⟩, ⟨"Rami", ⟨"Ewa"⟩⟩, ⟨"Sven", ⟨"Fabio"⟩⟩, ⟨"Tomoko", ⟨"Gabriela"⟩⟩, ⟨"Umar", ⟨"Helena"⟩⟩, ⟨"Vera", ⟨"Igor"⟩⟩, ⟨"Wyatt", ⟨"Jun"⟩⟩, ⟨"Xia", ⟨"Kim"⟩⟩, ⟨"Yassin", ⟨"Lucia"⟩⟩, ⟨"Zara", ⟨"Mohammed"⟩⟩⟩ Degree_of_separation ⟨"Wyatt", "Xia"⟩}
  }
⟩
