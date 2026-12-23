# Ten-Quail Coop

> Sizes below are the original design. The page's **Adjust size** control changes the total width, sleeping box width, depth, box height and floor height, and everything else follows.

Interactive 3D build model of an outdoor quail coop for up to ten birds. It's a 68″-wide (about 6′ with the legs), 2′-deep box on a stand under a steel shed roof that rests on its back edge, with a 35″ × 21″ sleeping box at one end (just over 5 sq ft, ½ sq ft per bird for ten) and two front doors (mesh for the run, plywood for the box).

- **Outdoor coop** (`#rim`): built in this order:
  1. **Floor:** a 68″ × 24″ frame of 2×2s with three 2×2 joists, covered with hardware cloth.
  2–3. **Walls:** the front and back are built flat as 2×2 plate-and-stud walls (bottom plate, top plate, 15″ studs, all 2×2), stood on the floor frame and screwed down. The end walls are built flat the same way and screwed between them, and a top cross plate goes over the divider.
  3. **Divider:** plywood screwed to the middle studs, stopping ½″ behind the front so the box door closes against it.
  4. **Walls:** hardware cloth over the whole top and the run's end and back; plywood over the sleeping box's back and end.
  5. **Legs:** pressure-treated 2×4 legs outside the ends, running up to the roof, with 45° knee braces to the rims. On the sleeping-box end the plywood holds the legs ½″ off the rim, so a ½″ plywood spacer goes behind the foot of each side brace to keep the brace lined up under the rim. The back legs go on with the coop lying on its front, and the front legs with it lying on its back.
  6. **Roof:** steel on two square 2×2 purlins lying on the leg tops, which are cut at 15° (no table saw needed). The back purlin's low edge rests on the box's back top rail. There are no rafters or roof rails.
  7. **Doors:** both doors hinge along the bottom onto the front rim and drop open. Each is held shut by a 3″ barrel bolt at its top outer corner, and there are no door stops. The mesh door has a 2×2 diagonal brace from the bottom corner by the divider up to the latch corner.

  The floor is 31″ up and the roof top is about 4′-10″, with the back of the roof resting on the box.

Open `index.html` in a browser. You can drag to rotate the model, open the doors, and switch to framing only to see the frame and every screw. The shopping list, cut list, build steps and weight estimate are generated from the same geometry. Each build step lists its pieces, pencil marks and numbered sub-steps, and plays an animation of the whole sequence.

`coop.html` is the same page without the document wrapper, which is the form used for publishing it as a Claude artifact.

## How sizes, steps and animations fit together

- **Sizes** live in `MODELS.rim.state` (inches), with limits in `SIZE`. `buildCoop` works everything out from them and returns the numbers the text needs in `ctx.g`. Never type a size that depends on them into the text; use `g`.
- **Wide or deep coops** get extra parts: a floor joist every 18″ or less, a back stud and top cross plate every 36″ or less, and a third hinge on doors over 42″. The roof keeps its 15° slope at any depth.
- **Steps** are `[title, g => ({marks, does}), key]`. `does` is the numbered list: `[short title, [details], [animation phases]]`.
- **Animation phases** are names like `fl.joists`. In `buildCoop`, `an([phase, from, group], [phase, group])` tags the parts and screws that follow, and `mv(phase, group, seconds, pose)` moves a whole group, such as a wall being stood up. Every part and screw in a step that animates needs a tag, and every tag has to appear in that step's `does`.
- **Turning the whole coop** is a move of group `'*'`: its pose gives the turn, height and shift of the whole model (`setHold`), as in the legs step. The wide view is worked out again for each way the coop lies.
- **The camera** is worked out, not typed in. It starts from the step's own angle in `STEP_VIEWS`. All the screws of one phase go in left to right while the camera slides along with them in a straight line. `planShots` only adds another angle for screws that cannot be seen from there, and picks the plan that turns the camera least. After changing parts, poses or angles, check that every screw is still on screen and unblocked while it goes in, and that the camera does not swing back and forth.

## Checklist for changes (for AI assistants and reviewers)

These are the kinds of mistakes that have already slipped into this model. Check each one after any change to the geometry, steps or lists.

### Fasteners: each screw has to fit the wood it lands in
- **Screws must not poke through.** Screw length ≤ total thickness it passes through, plus at least ¾″ of bite in the piece it ends in, without coming out the far side. Thicknesses: 2×2 = 1½″, 1×2 = ¾″ × 1½″, 2×4 = 1½″ × 3½″, ply ½″, OSB 7/16″.
- **Screws must land in the middle of a face, not an edge.** A ¾″ edge (a 1×2 laid flat) is too narrow for a #8 screw. This is why the divider cleats, floor ledgers and door frames are 2×2.
- **Owner's screw sizes:**
  - Already owned: #8 Torx deck screws in 3″ and 1⅝″, roofing screws with neoprene washers, fence staples, and a brad nailer.
  - Bought: #10 × 2½″ and #8 × 1¼″ deck screws.
  - No Phillips wood screws.
  - 1¼″ is the shortest screw available, so any part a hardware screw goes into must be at least 1¼″ thick, counting the ply in front of it.
- **Joints held by one screw get two 2″ brads first**, so they cannot twist.
- **Roofing screws go in the valleys** of the corrugated steel, not on the ridges.
- **Toe-screws** start about 1¼″ from the end and are driven at 45° toward it.
- **Each hinge and latch screw goes into solid wood behind it**, not into hardware cloth, and never into a door stop: that would screw the door shut.

### Gaps, overlaps and rodent-proofing
- **Allow for the siding.** Anything fixed to the outside of the box end stands ½″ off the framing. A part that has to line up with the framing needs a spacer there.
- **If the design has door stops, they form one unbroken run** around each opening on the top, bottom and latch side, meeting at the corners. With the door shut, the only gap left is the ⅛″ clearance around the door's edge.
- **With the doors shut, no door part may overlap a stop or the frame.** Check this using bounding boxes in the scene (see Testing).
- **Braces, cleats and stops must reach the parts they butt against.** On the outdoor coop the top side rails slope, so anything that meets them must be cut to the slope, not cut square at a fixed height.

### Structure and materials
- **Pressure-treated parts** (tinted green before painting) are anything low or damp: the legs/corner posts, bottom stretchers, leg-zone braces, and lower middle posts. Everything above the floor is untreated.
- **Every part needs something to attach to.** Latches and hinges need wood behind them; the latch catch goes on the 2×4.
- **No ¼″ plywood** (Lowe's only sells it sanded, which is too expensive). Use ½″ plywood, or 7/16″ OSB for the outdoor floor and roof deck.

### Build order
- **Each step must be doable with only the earlier steps in place.** Fit anything screwed from inside (cleats, door stops) before the walls, roof and hardware cloth close it in.
- **When you add, move or resize a part, update all of these to match:**
  - the step text (both coops)
  - the cut list notes
  - the "uses" text for each lumber size
  - the shopping and "already have" lists
  - the fastener counts

### Display
- **Paint shows only from the Paint step on, and only on outside faces.** The inside, and parts that are entirely inside (divider, cleats, stops, ledgers, joist, box-door frame), stay bare.
- **Framing only mode** shows bare wood and every screw except the door hardware.
- **Check on a phone-width screen.** Nothing should overlap: the step bar, the part info box and the toggles.

### Code and publishing
- **Use only `/* */` comments in generated code.** A `//` comment has broken the page twice.
- **Watch for loops without braces.** Adding a line to a brace-less `for` body breaks the script.
- **The page is built from `coop.html`.** After editing it, regenerate `index.html` from `coop.html` (the doctype wrapper plus `coop.html`), then publish from `coop.html`.

### Testing
- **Load both tabs in a headless browser and confirm there are no page errors.**
- **Render the views affected by a change and look at them:** the relevant build step, framing only, and the doors open and shut.
  - The sandbox cannot reach the three.js CDN. Route the cdnjs `three.min.js` and jsdelivr `OrbitControls.js` URLs to a local npm copy of `three@0.128.0`.
- **For geometry changes, also check numerically:**
  - Expose the scene.
  - Shut the doors.
  - Repeat at the smallest and largest sizes, not just the original.
  - Compare bounding boxes of door parts against stops and the frame, looking for overlaps and gaps.
