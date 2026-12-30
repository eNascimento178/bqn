⟨assert⟩ ← •Import "unittest.bqn"
⟨Remove_duplicates, Add_tracks, Common_tracks, Special_tracks, Same_tracks⟩ ← •Import "ozans_playlist.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Remove the duplicates: two duplicates"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 4‿7‿1 assert.ShouldEqual Remove_duplicates 4‿7‿4‿1‿7}
  }
  {
    description ⇐ "Remove the duplicates: no duplicates"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual Remove_duplicates 1‿2}
  }
  {
    description ⇐ "Join two playlists: one track in both"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1‿2‿3 assert.ShouldEqual 1‿2 Add_tracks 2‿3}
  }
  {
    description ⇐ "Join two playlists: the same tracks"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 1‿2 assert.ShouldEqual 1‿2 Add_tracks 2‿1}
  }
  {
    description ⇐ "Find the common tracks: two tracks"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 2‿4 assert.ShouldEqual 1‿2‿3‿4 Common_tracks 4‿5‿2}
  }
  {
    description ⇐ "Find the common tracks: no track"
    task ⇐ 3
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual 1‿2 Common_tracks 3‿4}
  }
  {
    description ⇐ "Find the special tracks: two tracks"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 1‿3 assert.ShouldEqual 1‿2‿3‿4 Special_tracks 4‿5‿2}
  }
  {
    description ⇐ "Find the special tracks: no track"
    task ⇐ 4
    Test ⇐ {𝕊 ·: ⟨⟩ assert.ShouldEqual 1‿2 Special_tracks 2‿1}
  }
  {
    description ⇐ "Compare two playlists: another order, and a duplicate"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual 1‿2‿2‿3 Same_tracks 3‿1‿2}
  }
  {
    description ⇐ "Compare two playlists: one is missing"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2‿3 Same_tracks 1‿2}
  }
  {
    description ⇐ "Compare two playlists: one more"
    task ⇐ 5
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual 1‿2 Same_tracks 1‿2‿3}
  }
⟩
