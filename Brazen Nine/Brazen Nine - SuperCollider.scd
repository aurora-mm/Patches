(
var voiceTable, masterTable, presets, grooves, noteMap, pads;
var lerp, cleanAmt, softclip, charClip, tube, follow, dec, svf, lp1, hp1, peakEq, lowShelf, highShelf,
	square, bank, ambience, tail, voiceDefs, common, noise;

voiceTable = [
	[\kick, "Kick", [
		[\tune, "Tune", 30, 100, 50, 50, 0, "Hz"],
		[\decay, "Decay", 0.08, 2.5, 0.34, 0.5, 0, "s"],
		[\pdepth, "Pitch Depth", 0, 60, 32, 0, 0, "st"],
		[\ptime, "Pitch Time", 0.005, 0.4, 0.218, 0.06, 0, "s"],
		[\punch, "Punch Curve", 0, 1, 1, 0, 0, ""],
		[\wave, "Sine/Tri", 0, 1, 0, 0, 0, ""],
		[\click, "Click", 0, 1, 0.065, 0, 0, ""],
		[\clicktone, "Click Tone", 0, 1, 0.24, 0, 0, ""],
		[\sub, "Sub", 0, 1, 0.38, 0, 0, ""],
		[\level, "Level", -24, 6, 0, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, 0, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.08, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.08, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.03, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.35, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.28, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.12, 0, 0, ""]
	]],
	[\snare, "Snare", [
		[\tune, "Tune", 100, 350, 178, 180, 0, "Hz"],
		[\detune, "Osc Spread", 0, 1, 0.32, 0, 0, ""],
		[\bodydecay, "Body Decay", 0.03, 0.6, 0.095, 0.15, 0, "s"],
		[\noisedecay, "Snap Decay", 0.05, 1, 0.23, 0.25, 0, "s"],
		[\blend, "Body/Snap", 0, 1, 0.84, 0, 0, ""],
		[\tone, "Snap Tone", 800, 10000, 1940, 3000, 0, "Hz"],
		[\reso, "Snap Reso", 0, 1, 0.17, 0, 0, ""],
		[\gate, "Reverb Gate", 0, 0.6, 0, 0.2, 0, "s"],
		[\level, "Level", -24, 6, 2.5, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, 0, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.1, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.14, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.24, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.41, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.42, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.25, 0, 0, ""]
	]],
	[\clap, "Clap", [
		[\count, "Flam Count", 3, 5, 3, 0, 1, ""],
		[\spacing, "Flam Spacing", 0.004, 0.03, 0.012, 0.012, 0, "s"],
		[\tail, "Tail", 0.08, 1.5, 0.21, 0.35, 0, "s"],
		[\freq, "Pop Freq", 500, 3500, 1160, 1300, 0, "Hz"],
		[\reso, "Pop Reso", 0, 1, 0.11, 0, 0, ""],
		[\width, "Tail Width", 0, 1, 0.61, 0, 0, ""],
		[\level, "Level", -24, 6, -2, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, 0, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.08, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.12, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.27, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.39, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.36, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.25, 0, 0, ""]
	]],
	[\hats, "Hats", [
		[\tune, "Tune", 0.5, 2, 1.12, 1, 0, "x"],
		[\cdecay, "Closed Decay", 0.015, 0.4, 0.103, 0.08, 0, "s"],
		[\odecay, "Open Decay", 0.15, 3, 0.43, 0.7, 0, "s"],
		[\tone, "Band Freq", 4000, 14000, 12700, 8000, 0, "Hz"],
		[\hp, "High-Pass", 2000, 12000, 9200, 6000, 0, "Hz"],
		[\level, "Level", -24, 6, -7, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, 0.09, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.08, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.08, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.23, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.38, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.28, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.36, 0, 0, ""]
	]],
	[\tomlo, "Lo Tom", [
		[\tune, "Tune", 55, 170, 98, 95, 0, "Hz"],
		[\decay, "Decay", 0.08, 1.5, 0.34, 0.4, 0, "s"],
		[\bend, "Bend", 0, 36, 7, 0, 0, "st"],
		[\click, "Click", 0, 1, 0.065, 0, 0, ""],
		[\gate, "Reverb Gate", 0, 0.6, 0, 0.2, 0, "s"],
		[\level, "Level", -24, 6, -5, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, -0.2, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.1, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.1, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.22, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.48, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.42, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.25, 0, 0, ""]
	]],
	[\tomhi, "Hi Tom", [
		[\tune, "Tune", 110, 340, 196, 180, 0, "Hz"],
		[\decay, "Decay", 0.08, 1.5, 0.22, 0.4, 0, "s"],
		[\bend, "Bend", 0, 36, 8, 0, 0, "st"],
		[\click, "Click", 0, 1, 0.078, 0, 0, ""],
		[\gate, "Reverb Gate", 0, 0.6, 0, 0.2, 0, "s"],
		[\level, "Level", -24, 6, -6, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, 0.2, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.1, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.1, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.26, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.48, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.42, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.25, 0, 0, ""]
	]],
	[\rim, "Rim", [
		[\tune, "Tune", 250, 900, 745, 480, 0, "Hz"],
		[\decay, "Decay", 0.01, 0.15, 0.023, 0.04, 0, "s"],
		[\tone, "Tone", 0, 1, 0.58, 0, 0, ""],
		[\level, "Level", -24, 6, -6.5, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, -0.18, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.06, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.06, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.34, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.45, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.56, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.27, 0, 0, ""]
	]],
	[\cow, "Cowbell", [
		[\tune, "Tune", 0.5, 2, 1.45, 1, 0, "x"],
		[\decay, "Decay", 0.05, 1.2, 0.125, 0.3, 0, "s"],
		[\tone, "Tone", 0, 1, 0.23, 0, 0, ""],
		[\level, "Level", -24, 6, -10, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, 0.21, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.06, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.07, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.29, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.45, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.48, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.26, 0, 0, ""]
	]],
	[\crash, "Crash", [
		[\tune, "Tune", 0.5, 2, 1.04, 1, 0, "x"],
		[\decay, "Decay", 0.4, 5, 1.58, 1.8, 0, "s"],
		[\tone, "Band Freq", 3000, 12000, 8600, 6000, 0, "Hz"],
		[\mix, "Metal/Noise", 0, 1, 0.89, 0, 0, ""],
		[\level, "Level", -24, 6, -11, 0, 0, "dB"],
		[\pan, "Pan", -1, 1, -0.09, 0, 0, ""],
		[\drive, "Drive", 0, 1, 0.06, 0, 0, ""],
		[\comp, "Comp", 0, 1, 0.1, 0, 0, ""],
		[\amb, "Ambience", 0, 1, 0.32, 0, 0, ""],
		[\vellevel, "Vel>Level", 0, 1, 0.49, 0, 0, ""],
		[\veltone, "Vel>Tone", 0, 1, 0.42, 0, 0, ""],
		[\veldecay, "Vel>Decay", 0, 1, 0.3, 0, 0, ""]
	]]
];
masterTable = [
	[\bold, "Boldness", 0, 1, 0.055, 0, 0, ""],
	[\tape, "Tape", 0, 1, 0.065, 0, 0, ""],
	[\glue, "Glue", 0, 1, 0.12, 0, 0, ""],
	[\duck, "Kick Duck", 0, 1, 0.21, 0, 0, ""],
	[\tilt, "Tilt", -1, 1, 0, 0, 0, ""],
	[\volume, "Volume", -24, 6, 0, 0, 0, "dB"]
];
presets = [
	["Brazen Default", []],
	["Tight Techno", [\kick_tune, 54, \kick_decay, 0.265, \kick_pdepth, 28, \kick_ptime, 0.135, \kick_click, 0.12, \kick_clicktone, 0.38, \kick_sub, 0.29, \kick_drive, 0.14, \snare_level, 1, \snare_tune, 206, \snare_bodydecay, 0.076, \snare_noisedecay, 0.16, \snare_blend, 0.76, \snare_tone, 2550, \snare_amb, 0.15, \clap_spacing, 0.008, \clap_tail, 0.145, \clap_freq, 1440, \clap_amb, 0.16, \hats_cdecay, 0.061, \hats_odecay, 0.29, \hats_tone, 11500, \hats_hp, 8400, \hats_amb, 0.14, \tomlo_decay, 0.23, \tomhi_decay, 0.155, \rim_tune, 690, \rim_decay, 0.017, \cow_decay, 0.084, \crash_decay, 1.08, \master_bold, 0.12, \master_tape, 0.095, \master_glue, 0.16, \master_duck, 0.28]],
	["Deep Sub", [\kick_tune, 41.2, \kick_decay, 0.54, \kick_pdepth, 27, \kick_ptime, 0.235, \kick_click, 0.035, \kick_clicktone, 0.15, \kick_sub, 0.52, \kick_amb, 0, \snare_level, 1, \snare_tune, 155, \snare_bodydecay, 0.14, \snare_noisedecay, 0.3, \snare_blend, 0.72, \snare_tone, 1650, \snare_amb, 0.34, \clap_freq, 975, \clap_tail, 0.31, \clap_width, 0.81, \clap_amb, 0.36, \hats_tune, 0.92, \hats_odecay, 0.61, \hats_tone, 10900, \hats_hp, 8000, \hats_level, -9, \hats_amb, 0.32, \tomlo_tune, 82.4, \tomlo_decay, 0.46, \tomhi_tune, 164.8, \tomhi_decay, 0.34, \rim_tune, 575, \cow_tune, 1.22, \crash_decay, 2.45, \crash_tone, 7100, \master_bold, 0.028, \master_duck, 0.34, \master_tilt, -0.09]],
	["Industrial Smash", [\kick_tune, 48, \kick_decay, 0.385, \kick_pdepth, 31, \kick_ptime, 0.15, \kick_wave, 0.08, \kick_click, 0.15, \kick_clicktone, 0.32, \kick_drive, 0.18, \snare_level, -2, \snare_tune, 172, \snare_detune, 0.57, \snare_bodydecay, 0.135, \snare_noisedecay, 0.25, \snare_blend, 0.74, \snare_tone, 2180, \snare_reso, 0.26, \snare_drive, 0.21, \snare_comp, 0.18, \snare_amb, 0.3, \clap_level, -4, \clap_count, 4, \clap_spacing, 0.009, \clap_freq, 1330, \clap_reso, 0.18, \hats_tune, 0.87, \hats_tone, 9700, \hats_hp, 7200, \hats_drive, 0.19, \hats_odecay, 0.35, \tomlo_bend, 13, \tomhi_bend, 15, \rim_tune, 530, \rim_drive, 0.16, \cow_tune, 0.94, \cow_tone, 0.43, \crash_mix, 0.74, \crash_decay, 1.24, \crash_tone, 7400, \master_bold, 0.18, \master_tape, 0.16, \master_glue, 0.21, \master_duck, 0.32, \master_tilt, -0.065, \master_volume, -0.7]],
	["Electro Click", [\kick_tune, 56, \kick_decay, 0.228, \kick_pdepth, 28, \kick_ptime, 0.105, \kick_click, 0.18, \kick_clicktone, 0.57, \kick_sub, 0.23, \snare_level, 3, \snare_tune, 235, \snare_bodydecay, 0.054, \snare_noisedecay, 0.115, \snare_blend, 0.89, \snare_tone, 3350, \snare_amb, 0.18, \clap_level, -4, \clap_spacing, 0.006, \clap_tail, 0.125, \clap_freq, 1730, \clap_width, 0.45, \hats_tune, 1.29, \hats_cdecay, 0.046, \hats_odecay, 0.235, \hats_tone, 13200, \hats_hp, 9900, \tomlo_tune, 123, \tomlo_decay, 0.15, \tomhi_tune, 246, \tomhi_decay, 0.108, \tomlo_click, 0.16, \tomhi_click, 0.19, \rim_tune, 865, \rim_decay, 0.014, \rim_tone, 0.73, \rim_amb, 0.16, \cow_tune, 1.68, \cow_decay, 0.075, \crash_decay, 0.88, \crash_tone, 9750, \master_bold, 0.075, \master_duck, 0.14, \master_tilt, 0.075]],
	["Synthwave Gated", [\kick_tune, 52, \kick_decay, 0.305, \kick_pdepth, 29, \kick_ptime, 0.178, \kick_wave, 0.04, \kick_click, 0.095, \kick_sub, 0.32, \snare_level, -1, \snare_tune, 192, \snare_detune, 0.46, \snare_bodydecay, 0.14, \snare_noisedecay, 0.19, \snare_blend, 0.72, \snare_tone, 2300, \snare_amb, 0.19, \snare_gate, 0.135, \clap_level, -4, \clap_count, 4, \clap_spacing, 0.01, \clap_tail, 0.19, \clap_freq, 1260, \clap_width, 0.78, \hats_cdecay, 0.082, \hats_odecay, 0.36, \hats_tone, 11600, \tomlo_tune, 87, \tomlo_decay, 0.4, \tomlo_bend, 11, \tomlo_gate, 0.175, \tomhi_tune, 174, \tomhi_decay, 0.31, \tomhi_bend, 12, \tomhi_gate, 0.145, \rim_decay, 0.031, \cow_tune, 1.17, \crash_decay, 1.95, \crash_mix, 0.82, \master_bold, 0.115, \master_tape, 0.135, \master_glue, 0.17]],
	["Synthwave Night Drive", [\kick_tune, 45, \kick_decay, 0.405, \kick_pdepth, 26, \kick_ptime, 0.195, \kick_click, 0.05, \kick_clicktone, 0.18, \kick_sub, 0.44, \snare_level, 0, \snare_tune, 164, \snare_bodydecay, 0.175, \snare_noisedecay, 0.32, \snare_blend, 0.78, \snare_tone, 1770, \snare_amb, 0.25, \snare_gate, 0.235, \clap_level, -4, \clap_count, 4, \clap_spacing, 0.014, \clap_tail, 0.355, \clap_freq, 1040, \clap_width, 0.88, \clap_amb, 0.4, \hats_tune, 0.96, \hats_cdecay, 0.115, \hats_odecay, 0.67, \hats_tone, 10200, \hats_hp, 7600, \hats_amb, 0.36, \tomlo_tune, 90, \tomlo_decay, 0.51, \tomlo_amb, 0.41, \tomhi_tune, 135, \tomhi_decay, 0.365, \tomhi_amb, 0.47, \rim_tune, 510, \rim_amb, 0.46, \cow_tune, 1.08, \cow_decay, 0.22, \crash_tune, 0.92, \crash_decay, 2.84, \crash_tone, 6850, \crash_amb, 0.44, \master_bold, 0.072, \master_tape, 0.15, \master_duck, 0.24, \master_tilt, -0.13]]
];
grooves = [
	[[\kick, ["9...9...9...9...", "9...9...9..69..."]], [\snare, ["....8.......8..3"]], [\clap, ["....7.......8..."]], [\hatc, ["75.575.575.575.5"]], [\hato, ["..7...7...7...7."]], [\rim, [".......6.....5.."]], [\cow, ["..........6....."]]],
	[[\kick, ["9...9...9...9..."]], [\clap, ["....8.......8..."]], [\rim, ["...5..6....5..6.", "...5..6..5...6.."]], [\hatc, ["6453645364536453"]], [\hato, ["..8...8...8...8."]], [\tomlo, ["................", ".........6..5..."]]],
	[[\kick, ["9......7..8.....", "9......7..8..6.."]], [\snare, ["........9......."]], [\clap, ["........7......."]], [\hatc, ["5.5.5.555.5.5.5.", "5.5.5.555.5.5444"]], [\hato, ["..............6."]], [\rim, ["......4.....4..."]]],
	[[\kick, ["9..9..9.9..9..9.", "9..9..9.9.9.9.9."]], [\snare, ["....9.......9..."]], [\clap, ["............8..."]], [\hatc, ["7.7.7.7.7.7.7.7."]], [\hato, ["......8.......8."]], [\cow, ["..6..6....6..6.."]], [\crash, ["8...............", "................"]]],
	[[\kick, ["9.....9...9.....", "9..9......9..9.."]], [\snare, ["....9.......9..."]], [\clap, ["....6.......7..4"]], [\hatc, ["6565656565656565"]], [\hato, ["..........7....."]], [\cow, ["..6..6..6.5..6.."]], [\rim, [".5.....5.5.....5"]]],
	[[\kick, ["9.......9.9.....", "9.......9.....9."]], [\snare, ["....9.......9..."]], [\clap, ["............6..."]], [\hatc, ["7.5.7.5.7.5.7.5."]], [\hato, ["..............7."]]],
	[[\kick, ["9.......9.......", "9.......9..7...."]], [\snare, ["....9.......9..."]], [\clap, ["....5.......6..."]], [\hatc, ["6.4.6.4.6.4.6.44"]], [\hato, ["......6........."]], [\rim, ["..........4..4.."]]]
];

pads = [
	\kick -> [\kick, 0, "Kick"], \snare -> [\snare, 0, "Snare"], \clap -> [\clap, 0, "Clap"],
	\hatc -> [\hats, 0, "Closed Hat"], \hato -> [\hats, 1, "Open Hat"], \tomlo -> [\tomlo, 0, "Lo Tom"],
	\tomhi -> [\tomhi, 0, "Hi Tom"], \rim -> [\rim, 0, "Rim"], \cow -> [\cow, 0, "Cowbell"], \crash -> [\crash, 0, "Crash"]
];
noteMap = Dictionary[
	35 -> \kick, 36 -> \kick, 38 -> \snare, 40 -> \snare, 39 -> \clap, 42 -> \hatc, 44 -> \hatc, 46 -> \hato,
	41 -> \tomlo, 43 -> \tomlo, 45 -> \tomhi, 47 -> \tomhi, 48 -> \tomhi, 50 -> \tomhi, 37 -> \rim, 56 -> \cow,
	49 -> \crash, 51 -> \crash, 57 -> \crash
];

lerp = { |a, b, t| a + ((b - a) * t) };
cleanAmt = { |bold| var t = (1 - (2 * bold)).clip(0, 1); t * t * (3 - (2 * t)) };
softclip = { |x| var y = x.clip(-1.5, 1.5); y - (0.148148148 * y * y * y) };
charClip = { |x, clean|
	var over = (x.abs - 0.75).max(0);
	lerp.(softclip.(x), x.clip(-0.75, 0.75) + (x.sign * over / (1 + (4 * over))), clean)
};
tube = { |x, gain, bias| (((x * gain) + bias).tanh - bias.tanh) / ((gain + bias).tanh - bias.tanh) };
noise = { WhiteNoise.ar * if(SampleRate.ir < 60000, 0.5.sqrt, 1) };
follow = { |x, atk, rel| LagUD.ar(x, atk * 6.9077553, rel * 6.9077553) };
dec = { |t, sec| (t * -6.9078 / sec.max(0.0001)).exp };
svf = { |x, fc, q, type|
	var sr = SampleRate.ir;
	var g = (pi * fc.clip(10, sr * 0.45) / sr).tan, k = 1 / q.max(0.3), n = 1 / (1 + (g * (g + k)));
	var b1 = 2 * (1 - (g * g)) * n, b2 = ((g * (k - g)) - 1) * n;
	switch(type,
		\bp, { SOS.ar(x, g * n, 0, (g * n).neg, b1, b2) },
		\hp, { SOS.ar(x, n, -2 * n, n, b1, b2) },
		\lp, { SOS.ar(x, g * g * n, 2 * g * g * n, g * g * n, b1, b2) })
};
lp1 = { |x, fc| OnePole.ar(x, (2pi * fc.min(SampleRate.ir * 0.45) / SampleRate.ir).neg.exp) };
hp1 = { |x, fc| x - lp1.(x, fc) };
peakEq = { |x, fc, q, db|
	var a = 10 ** (db / 40), w = 2pi * fc / SampleRate.ir, al = w.sin / (2 * q), n = 1 / (1 + (al / a)), c = 2 * w.cos * n;
	SOS.ar(x, (1 + (al * a)) * n, c.neg, (1 - (al * a)) * n, c, ((al / a) - 1) * n)
};
lowShelf = { |x, fc, db|
	var a = 10 ** (db / 40), w = 2pi * fc / SampleRate.ir, c = w.cos, s = 2 * a.sqrt * w.sin * 0.70710678;
	var p = a + 1, m = a - 1, n = 1 / (p + (m * c) + s);
	SOS.ar(x, a * (p - (m * c) + s) * n, 2 * a * (m - (p * c)) * n, a * (p - (m * c) - s) * n,
		2 * (m + (p * c)) * n, (s - p - (m * c)) * n)
};
highShelf = { |x, fc, db|
	var a = 10 ** (db / 40), w = 2pi * fc / SampleRate.ir, c = w.cos, s = 2 * a.sqrt * w.sin * 0.70710678;
	var p = a + 1, m = a - 1, n = 1 / (p - (m * c) + s);
	SOS.ar(x, a * (p + (m * c) + s) * n, -2 * a * (m + (p * c)) * n, a * (p + (m * c) - s) * n,
		-2 * (m - (p * c)) * n, (s - p + (m * c)) * n)
};
square = { |freq, start = 0|
	var dt = (freq / SampleRate.ir).min(0.45), t = (Phasor.ar(0, dt, 0, 1) + start) % 1;
	var blep = { |t|
		var a = t / dt, b = (t - 1) / dt;
		((t < dt) * ((2 * a) - (a * a) - 1)) + ((t > (1 - dt)) * ((b * b) + (2 * b) + 1))
	};
	[((t < 0.5) * 2 - 1) + blep.(t) - blep.((t + 0.5) % 1), t]
};
bank = { |freqs, mul, spread| (freqs.collect { |f, i| square.(f * mul, spread * i)[0] }).sum / 6 };

ambience = { |in, size, t60, damp, hp|
	var sr = SampleRate.ir, bs = BlockSize.ir, x = in, d, z, sum;
	var len = { |ms, least| (ms * 0.001 * size * sr).floor.max(least).bitOr(1) };
	[4.7, 1.9].do { |ms|
		var dt = (len.(ms, 4) + 0.1) / sr;
		x = AllpassN.ar(x, 0.012, dt, dt * 13.522709);
	};
	d = LocalIn.ar(4);
	z = [23.1, 29.3, 34.7, 41.9].collect { |ms, i| lp1.(DelayN.ar(d[i], 0.06, (len.(ms, 8) - bs + 0.1) / sr), damp) };
	sum = z.sum * 0.5;
	LocalOut.ar([23.1, 29.3, 34.7, 41.9].collect { |ms, i|
		x + ((z[i] - sum) * (10 ** (-3 * len.(ms, 8) / (t60.max(0.05) * sr))))
	});
	[hp1.(z[0] - z[3], hp), hp1.(z[1] - z[2], hp)]
};

common = {
	var trig = T2A.ar(\t_trig.tr(0)), on = PulseCount.ar(trig).min(1), vk = \vel.kr(1), v = Latch.ar(vk, trig);
	var bold = \bold.kr(0.055), drive = \drive.kr(0.1), vl = \vellevel.kr(0.4), vt = \veltone.kr(0.4), vd = \veldecay.kr(0.3);
	(
		trig: trig, on: on, v: v, vk: vk,
		t: Sweep.ar(trig, 1) + ((1 - on) * 1000),
		dt: SampleDur.ir,
		d: Select.kr(bold < 0.5, [(drive + ((bold - 0.5) * 0.6)).clip(0, 1), drive * (0.4 + (1.2 * bold))]),
		clean: cleanAmt.(bold) * (1 - (drive * drive)),
		amp: lerp.(1, v * v.sqrt, vl),
		tone: { |lo = 0, vel| lerp.(1, lo + ((1 - lo) * (vel ? v)), vt) },
		decay: 1 - (vd * 0.6 * (1 - v)),
		gain: v.max(0.004) ** (1.6 * vl)
	)
};
tail = { |c, l, r, cfg, gate = 0|
	var f = (floor: 0, max: 0.3, size: 1, tlo: 0.3, thi: 0.8, damp: 6000, hp: 300, duck: 0.5, parallel: false, atk: 5, rel: 80, trim: 1).putAll(cfg);
	var cm = \comp.kr(0.1), amb = \amb.kr(0.2), level = l.abs, thr, ratio, env, g, k, dry, wet, gated, wg, th, gains, clean = c[\clean];
	if(r.notNil) { level = level.max(r.abs) };
	env = follow.(level, f[\atk] * 0.001, f[\rel] * 0.001);
	if(f[\parallel]) {
		g = (env / (-32.dbamp)).max(1) ** (0.1 - 1);
		k = 1 + (g * cm * (1 - (0.84 * clean)) * lerp.(16, 23, c[\d]).dbamp);
	} {
		thr = lerp.(-3, -20, cm); ratio = lerp.(2, 6, cm);
		g = (env / thr.dbamp).max(1) ** (ratio.reciprocal - 1);
		k = g * (thr.neg * (1 - ratio.reciprocal) * 0.7 * (1 - (0.75 * clean))).dbamp;
	};
	dry = [l, r].reject(_.isNil).collect { |x|
		var y = charClip.(x * k, clean) * c[\gain] * c[\on];
		y + (Latch.ar(Delay1.ar(y), c[\trig]) * dec.(c[\t], 0.004))
	};
	gated = if(gate.isNumber) { 0 } { gate > 0.005 };
	wet = f[\floor] + ((f[\max] - f[\floor]) * amb);
	wg = Select.ar(gated, [
		wet * (1 - (f[\duck] * follow.(level, 0.001, 0.07).min(1))),
		wet * 2.2 * LagUD.ar((c[\t] < gate) * c[\on], 0.0015 * 6.9077553, 0.03)
	]);
	wet = ambience.(dry.sum / dry.size, f[\size],
		Select.kr(gated, [lerp.(f[\tlo], f[\thi], amb), 1.6.max(f[\thi] * 1.5)]),
		f[\damp] * (1 + (0.3 * gated)), f[\hp]);
	th = (\pan.kr(0).clip(-1, 1) + 1) * 0.25pi;
	gains = Lag.kr(\level.kr(0).dbamp * f[\trim] * [th.cos, th.sin] * 1.41421356, 0.069);
	wet = ([dry[0], dry.last] + (wet * wg)) * gains;
	DetectSilence.ar(wet.abs.sum + c[\trig], 2.0e-5, 0.15, doneAction: 1);
	Out.ar(\out.kr(0), wet);
};

voiceDefs = (
	kick: {
		var c = common.(), t = c[\t], d = c[\d], cl = c[\clean], sr = SampleRate.ir;
		var ct = \clicktone.kr(0.24), decay = \decay.kr(0.34) * c[\decay], early = lerp.(1, 0.14, cl), split = 0.58 * decay;
		var pt = t / \ptime.kr(0.218).max(0.003), pe = lerp.((1 - pt).max(0), (-5 * pt).exp, \punch.kr(1));
		var inc = \tune.kr(50) * (2 ** (\pdepth.kr(32) * c[\tone].(0.6) / 12 * pe)) / sr;
		var ph = (Phasor.ar(c[\trig], inc, 0, 1) + inc) % 1, sn = (2pi * ph).sin, tri = ((((ph - 0.25).abs - 0.5).abs) - 0.25) * 4;
		var amp = (-6.9078 * ((early * t.min(split) / decay) + ((t - split).max(0) * (1 - (0.58 * early)) / (0.42 * decay)))).exp;
		var fmEnv = dec.(t, 0.006), x, fast, slow;
		x = lerp.(sn, tri, \wave.kr(0)) * amp * ((t + c[\dt]) / lerp.(0.0006, 0.003, cl)).min(1) * c[\amp];
		x = x + (((svf.(noise.() * dec.(t, lerp.(0.012, 0.004, ct)), lerp.(1200, 7500, ct), 1.2, \bp) * 1.8)
			+ ((2pi * Phasor.ar(c[\trig], lerp.(700, 2600, ct) / sr * (1 + (4 * fmEnv)), 0, 1)).sin * fmEnv * 0.6))
			* \click.kr(0.065) * c[\tone].(0) * c[\amp]);
		x = x * c[\on];
		fast = follow.(x.abs, 0.0003, 0.05); slow = follow.(x.abs, 0.02, 0.05);
		x = x * (1 + (lerp.(0.5, 1.6, d) * (1 - cl) * ((fast - slow) / (slow + 0.05)).clip(0, 2)));
		x = charClip.(x * (lerp.(1, 1.8, d) - (0.24 * cl)), cl);
		x = hp1.(tube.(x, lerp.(1.6, 9, d * d) - (1.4 * cl), lerp.(0.12, 0.4, d) * (1 - cl)), 12);
		x = lowShelf.(x, 70, lerp.(1, 10, \sub.kr(0.38)) * (1 - (0.55 * cl)));
		x = peakEq.(x, 290, 0.9, lerp.(-2.5, -6.5, d) * (1 - cl));
		x = highShelf.(x, 3500, lerp.(1, 5, d));
		tail.(c, x * 0.8, nil, (max: 0.3, size: 0.7, tlo: 0.2, thi: 0.6, damp: 4500, hp: 220, atk: 8, rel: 90, trim: 0.9));
	},
	snare: {
		var c = common.(), t = c[\t], d = c[\d], cl = c[\clean], sr = SampleRate.ir, nz = noise.();
		var osc = { |ph| ((2pi * ph).sin * 0.65) + (1.4 * ((((ph - 0.25).abs - 0.5).abs) - 0.25)) };
		var f = \tune.kr(178) * (1 + (lerp.(0.25, 0.9, d) * (0.5 + (0.5 * c[\v])) * dec.(t, 0.035))) / sr;
		var f2 = f * (1 + \detune.kr(0.32)), bd = \bodydecay.kr(0.095) * c[\decay], blend = \blend.kr(0.84).clip(0, 1) * 0.5pi;
		var atk = ((t + c[\dt]) / lerp.(0.0004, 0.0016, cl)).min(1), ng = lerp.(2, 16, d * d) - (1.15 * cl);
		var fc = \tone.kr(1940) * c[\tone].(0.55, c[\vk]), reso = \reso.kr(0.17), q = 0.7 + (reso * 5), body, nEnv, raw, snap, x;
		body = (osc.((Phasor.ar(c[\trig], f, 0, 1) + f) % 1) * dec.(t, bd)) + (osc.((Phasor.ar(c[\trig], f2, 0, 1) + f2 + 0.25) % 1) * dec.(t, bd * 0.6) * 0.7);
		body = tube.(body * 0.7 * atk, lerp.(1.4, 5, d) - cl, 0.2 * (1 - cl));
		nEnv = (((0.55 - (0.32 * cl)) * dec.(t, 0.02)) + (0.6 * dec.(t, \noisedecay.kr(0.23) * c[\decay]))) * atk;
		raw = ((svf.(nz, fc, q, \hp) * (0.55 - (0.34 * cl))) + (svf.(nz, fc, q, \bp) * (0.5 + reso))) * nEnv;
		snap = lp1.((((raw * ng) + 0.15).tanh - 0.1489) / ng.sqrt, 11000);
		x = softclip.(hp1.(((body * blend.cos) + (snap * blend.sin * 1.5)) * c[\amp], 30) * 1.1);
		tail.(c, x, nil, (floor: 0.09, max: 0.6, size: 0.85, tlo: 0.35, thi: 1.3, damp: 7000, hp: 380, duck: 0.6,
			parallel: true, atk: 1, rel: 70, trim: 0.8), \gate.kr(0));
	},
	clap: {
		var c = common.(), t = c[\t], d = c[\d], cl = c[\clean], nz = noise.();
		var count = \count.kr(3).round.clip(3, 5), sp = \spacing.kr(0.012), reso = \reso.kr(0.11), freq = \freq.kr(1160);
		var q = 1.5 + (reso * (9 - (5 * cl))), gain = lerp.(2.2, 11, d * d) - (1.25 * cl), amp = c[\amp] * c[\tone].(0.6);
		var starts = [DC.ar(0)], burst = 0, last = 0, te, mid, side;
		4.do { |i| starts = starts.add(starts[i] + (sp * (1 + (0.12 * Latch.ar(WhiteNoise.ar, c[\trig]))))) };
		5.do { |i|
			var since = t - starts[i], until = if(i < 4) { (t < starts[i + 1]).max(count <= (i + 1)) } { 1 };
			burst = burst + ((since >= 0) * until * (count > i) * (1 - (0.12 * (count - 1 - i))) * dec.(since.max(0), sp * (1.6 + (1.8 * cl))));
			last = last + (starts[i] * (count |==| (i + 1)));
		};
		te = (t >= last) * dec.((t - last).max(0), \tail.kr(0.21) * c[\decay]);
		mid = (svf.(nz * burst, freq, q, \bp) * q.sqrt * 0.9 * (1.3 - (0.62 * cl))) + (svf.(nz * te, freq * 0.92, 0.8 + (reso * 3), \bp) * 0.9);
		side = svf.(noise.() * te, freq * 1.35, 0.8 + (reso * 2), \bp) * \width.kr(0.61) * 0.9;
		#mid, side = [mid + side, mid - side].collect { |x| hp1.((x * gain * amp).tanh / gain.sqrt, 350) * 1.5 };
		tail.(c, mid, side, (floor: 0.1, max: 0.65, size: 1.15, tlo: 0.3, thi: 1.1, damp: 6500, hp: 450, duck: 0.4,
			parallel: true, atk: 1.5, rel: 90, trim: 0.8));
	},
	hats: {
		var c = common.(), t = c[\t] + c[\dt], d = c[\d], cl = c[\clean];
		var len = lerp.(0.0003, 0.0018, cl), n = len * SampleRate.ir, u = (t / len).min(1), rest, env, src, hp, x, h, gain;
		var decay = Select.kr(\open.kr(0), [\cdecay.kr(0.103), \odecay.kr(0.43)]) * c[\decay];
		rest = (u < 1) * (n.neg * ((u ** 3 / 3) + (u ** 5 / 10) + (u ** 7 / 21))).exp;
		env = c[\amp] * (1 - rest) * dec.((t - len).max(0), decay) * c[\on];
		env = env + (Latch.ar(Delay1.ar(env), c[\trig]) * 0.25 * rest);
		src = lerp.(bank.([205.3, 304.4, 369.6, 522.7, 540, 800], \tune.kr(1.12) * 1.95, 0.137), noise.() * 0.18, 0.88 * cl);
		hp = \hp.kr(9200) * lerp.(1, 1.35 - (0.35 * c[\vk]), \veltone.kr);
		x = svf.(src, \tone.kr(12700), 1.6, \bp) + (0.25 * svf.(src, \tone.kr, 1.6, \hp));
		x = svf.(svf.(x, hp, 0.9, \hp), hp, 0.6, \hp) * env * 6;
		h = hp1.(x, 6000);
		x = x + (hp1.(h * h.abs, 7000) * lerp.(0.5, 3, d) * (1 - cl));
		gain = lerp.(3, 14, d * d) - (2.1 * cl);
		tail.(c, (x * gain).tanh / gain.sqrt * 1.2, nil, (floor: 0.05, max: 0.4, size: 0.55, tlo: 0.15, thi: 0.5, damp: 12000,
			hp: 3000, duck: 0.3, atk: 2, rel: 50, trim: 0.8));
	},
	tom: {
		var c = common.(), t = c[\t], d = c[\d], cl = c[\clean], tune = \tune.kr(98), sr = SampleRate.ir, x;
		var inc = tune * (2 ** (\bend.kr(7) * (0.6 + (0.4 * c[\v])) / 12 * dec.(t, 0.12))) / sr;
		var ph = (Phasor.ar(c[\trig], inc, 0, 1) + inc) % 1;
		x = (((2pi * ph).sin * 0.8) + ((((ph - 0.25).abs - 0.5).abs - 0.25) * 0.8)) * dec.(t, \decay.kr(0.34) * c[\decay]);
		x = x * ((t + c[\dt]) / 0.0006).min(1) * c[\amp] * c[\on];
		x = x + (svf.(noise.() * dec.(t, 0.01), tune * 14, 1, \bp) * 1.5 * \click.kr(0.065) * c[\tone].(0) * c[\amp]);
		x = hp1.(tube.(x, lerp.(1.6, 8, d * d) - (1.3 * cl), lerp.(0.15, 0.4, d) * (1 - cl)), 25);
		x = peakEq.(x, tune * 2.4, 0.8, lerp.(1, 5, d));
		tail.(c, x * 0.8, nil, (floor: 0.05, max: 0.45, size: 0.9, tlo: 0.3, thi: 0.9, damp: 5000, hp: 250, atk: 6, rel: 90, trim: 0.85),
			\gate.kr(0));
	},
	rim: {
		var c = common.(), t = c[\t], cl = c[\clean], x;
		x = [1, 1.47, 2.31].collect { |ratio, i|
			(2pi * Phasor.ar(c[\trig], \tune.kr(745) * ratio * SampleDur.ir, 0, 1)).sin * dec.(t, \decay.kr(0.023) * c[\decay] / (1 + (0.5 * i)))
		}.sum * 0.4;
		x = x + (noise.() * dec.(t, 0.003) * (0.5 - (0.32 * cl)) * c[\tone].(0));
		x = (x * (lerp.(3, 16, c[\d]) - (2.2 * cl)) * c[\amp] * c[\on]).tanh;
		x = svf.(x, lerp.(250, 1400, \tone.kr(0.58)), 1.4, \hp) * 0.75;
		tail.(c, x, nil, (floor: 0.06, max: 0.5, size: 0.6, tlo: 0.2, thi: 0.7, damp: 8000, hp: 500, duck: 0.3, atk: 1, rel: 40, trim: 0.8));
	},
	cow: {
		var c = common.(), t = c[\t], cl = c[\clean], tune = \tune.kr(1.45), a = square.(540 * tune), b = square.(800 * tune);
		var fc = lerp.(900, 3400, \tone.kr(0.23)) * tune, gain = lerp.(1.5, 9, c[\d] * c[\d]), x, env;
		x = lerp.((a[0] + b[0]) * 0.5, ((2pi * a[1]).sin + (2pi * b[1]).sin) * 0.5, 0.94 * cl);
		env = ((0.6 * dec.(t, 0.04)) + (0.4 * dec.(t, \decay.kr(0.125) * c[\decay]))) * (1 - (cl * dec.(t, 0.0025)));
		x = (svf.(x, fc, 2.2, \bp) * 1.6) + (svf.(x, fc, 2.2, \lp) * 0.3);
		tail.(c, (x * env * c[\amp] * gain * c[\on]).tanh / gain.sqrt, nil, (floor: 0.05, max: 0.45, size: 0.7, tlo: 0.2, thi: 0.8,
			damp: 7000, hp: 500, atk: 2, rel: 60, trim: 0.7));
	},
	crash: {
		var c = common.(), t = c[\t], cl = c[\clean], d = c[\d], mix = \mix.kr(0.89), fc = \tone.kr(8600), x, side, env, gain;
		env = ((dec.(t, \decay.kr(1.58) * c[\decay]) * 0.75) + (dec.(t, 0.08) * (0.6 - (0.5 * cl))));
		env = env * ((t + c[\dt]) / lerp.(0.001, 0.009, cl)).min(1) * c[\amp] * c[\tone].(0.6) * c[\on];
		x = (bank.([245.1, 367.3, 433.9, 611.5, 689.2, 931.7], \tune.kr(1.04) * 2.3, 0.171) * 5 * (1 - mix)) + (noise.() * 1.2 * mix);
		x = svf.(x, fc, 0.9, \bp) + (0.4 * svf.(x, fc, 0.9, \hp));
		x = svf.(x, fc * 0.45, 0.7, \hp) * env;
		side = hp1.(noise.(), 5000) * env * 0.35 * (0.3 + (0.7 * mix));
		gain = lerp.(2, 10, d * d) - (1.1 * cl);
		x = [x + side, x - side].collect { |y| (y * gain).tanh / gain.sqrt * 1.1 };
		tail.(c, x[0], x[1], (floor: 0.1, max: 0.6, size: 1.3, tlo: 0.6, thi: 1.8, damp: 11000, hp: 1500, duck: 0.2, atk: 3, rel: 120, trim: 0.75));
	},
	master: {
		var kick = In.ar(\kickbus.kr(0), 2), rest = In.ar(\restbus.kr(0), 2), x;
		var tape = \tape.kr(0.065).clip(0, 1), cl = cleanAmt.(\bold.kr(0.055)), glue = \glue.kr(0.12).clip(0, 1), tilt = \tilt.kr(0).clip(-1, 1) * 5;
		var head = 1 - (0.72 * cl * (1 - tape)), bias = 0.06 * head, drive = lerp.(1, 3.5, tape), thr = lerp.(-2, -18, glue), ratio = lerp.(2, 5, glue);
		x = (kick + (rest * (1 - (\duck.kr(0.21).clip(0, 1) * 0.8 * (follow.(kick[0].abs.max(kick[1].abs), 0.002, 0.16) * 1.4).min(1))))) * 0.5;
		x = x.collect { |s|
			s = lowShelf.(s, 80, lerp.(0.5, 3, tape));
			s = (((s * drive * head) + bias).tanh - bias.tanh) / (drive ** 0.55) / head;
			lp1.(hp1.(s, 8), lerp.(19000, 9500, tape))
		};
		x = x * ((follow.(x[0].abs.max(x[1].abs), 0.012, 0.14) / thr.dbamp).max(1) ** (ratio.reciprocal - 1));
		x = x * (thr.neg * (1 - ratio.reciprocal) * 0.5).dbamp * \volume.kr(0).dbamp;
		x = x.collect { |s| charClip.(highShelf.(lowShelf.(s, 700, tilt.neg), 700, tilt), cl) * 0.93 };
		Out.ar(\out.kr(0), x);
	}
);

if(~b9.notNil) { ~b9.quit };
~b9 = (
	voices: voiceTable, master: masterTable, presets: presets, grooves: grooves, pads: pads,
	values: IdentityDictionary.new, synths: (), current: 0, listeners: [],
	defs: voiceDefs.collect { |func, key| SynthDef(("brazen9_" ++ key).asSymbol, func) },
	ids: { |self| self[\values].keys.asArray.sort },
	defaults: { |self|
		var d = IdentityDictionary.new;
		self[\voices].do { |v| v[2].do { |p| d[(v[0] ++ "_" ++ p[0]).asSymbol] = p[4] } };
		self[\master].do { |p| d[("master_" ++ p[0]).asSymbol] = p[4] };
		d
	},
	targets: { |self, id|
		var parts = id.asString.split($_), voice = parts[0].asSymbol, name = parts[1].asSymbol;
		if(voice == \master) {
			[[\master, name]] ++ if(name == \bold) { self[\voices].collect { |v| [v[0], \bold] } } { [] }
		} { [[voice, name]] }
	},
	apply: { |self, id, value| self.targets(id).do { |t| self[\synths][t[0]] !? { |syn| syn.set(t[1], value) } } },
	param: { |self, id, value|
		if(self[\values][id].isNil) { ("Brazen Nine: no parameter called " ++ id).warn } {
			self[\values][id] = value; self.apply(id, value);
			self[\listeners].do { |f| f.(id, value) };
		};
		value
	},
	preset: { |self, which = 0|
		var i = if(which.isNumber) { which.asInteger } { self[\presets].detectIndex { |p| p[0] == which.asString } }, target;
		if(i.isNil or: { self[\presets][i ? -1].isNil }) { ("Brazen Nine: no kit called " ++ which).warn } {
			target = self.defaults; self[\presets][i][1].pairsDo { |id, v| target[id] = v };
			self[\current] = i;
			target.keysValuesDo { |id, v| self.param(id, v) };
			self[\listeners].do { |f| f.(\preset, i) };
			("Brazen Nine: " ++ self[\presets][i][0]).postln;
		};
	},
	hit: { |self, pad, vel = 0.9|
		var p = self[\pads].detect { |a| a.key == pad };
		if(p.isNil) { ("Brazen Nine: no pad called " ++ pad).warn } {
			self[\synths][p.value[0]] !? { |syn| syn.run(true); syn.set(\vel, vel.clip(0, 1), \open, p.value[1], \t_trig, 1) };
		};
	},
	groove: { |self, on = true|
		self[\player] !? { |r| r.stop }; self[\player] = nil;
		if(on) {
			self[\player] = Routine {
				var step = 0;
				loop {
					self[\grooves][self[\current]].do { |row|
						var pat = row[1][(step div: 16) % row[1].size], ch = pat[step % 16];
						if(ch != $.) { Server.default.makeBundle(Server.default.latency, { self.hit(row[0], ch.digit * 14 / 127) }) };
					};
					step = step + 1; 0.125.wait;
				}
			}.play(SystemClock);
		};
		self[\listeners].do { |f| f.(\groove, on) };
	},
	quit: { |self|
		self[\player] !? { |r| r.stop }; self[\player] = nil;
		self[\midi] !? { |m| m.free };
		self[\group] !? { |g| g.free }; self[\buses].do { |b| b.free };
		self[\synths].clear; self[\listeners] = []; self[\buses] = nil; self[\group] = nil;
		self[\window] !? { |w| if(w.isClosed.not) { w.onClose = nil; w.close } };
	},
	start: { |self|
		var s = Server.default;
		if(s.serverRunning.not) { s.options.blockSize = 32; s.options.numWireBufs = 512; s.options.memSize = s.options.memSize.max(65536) };
		s.waitForBoot {
			self[\defs].do { |d| d.add }; s.sync;
			self[\buses] = [Bus.audio(s, 2), Bus.audio(s, 2)];
			self[\group] = Group.new(s);
			self[\voices].do { |v|
				var key = v[0], name = if([\tomlo, \tomhi].includes(key)) { \tom } { key };
				self[\synths][key] = Synth.newPaused(("brazen9_" ++ name).asSymbol, [\out, self[\buses][(key != \kick).binaryValue]], self[\group], \addToTail);
			};
			self[\synths][\master] = Synth(\brazen9_master, [\kickbus, self[\buses][0], \restbus, self[\buses][1], \out, 0], self[\group], \addToTail);
			s.sync;
			self.preset(self[\current]);
			MIDIClient.initialized.not.if { MIDIIn.connectAll };
			self[\midi] = MIDIFunc.noteOn { |vel, note| noteMap[note] !? { |pad| { self.hit(pad, vel / 127) }.value } }.permanent_(true);
			{ self.openWindow }.defer;
		};
	},
	openWindow: { |self|
		var bg = Color.new255(20, 20, 24), panel = Color.new255(32, 32, 38), text = Color.new255(232, 230, 225), dim = Color.new255(140, 138, 134), hot = Color.new255(255, 106, 61);
		var knobs = IdentityDictionary.new, win, stack, tabs, menu, play, page, show, format, fixed;
		var small = Font.sansSerif(11), bold = Font.sansSerif(13, true);
		fixed = { |v, n| var m = (10 ** n).asInteger, i = (v.abs * m).round.asInteger;
			if((v < 0) and: { i > 0 }) { "-" } { "" } ++ (i div: m) ++ "." ++ (i % m).asString.padLeft(n, "0") };
		format = { |p, v|
			case { p[6] >= 1 } { v.round.asInteger.asString }
			{ (p[7] == "s") and: { v < 1 } } { (v * 1000).round.asInteger.asString ++ " ms" }
			{ (p[3] - p[2]) > 500 } { v.round.asInteger.asString + p[7] }
			{ (p[3] - p[2]) > 20 } { (fixed.(v, 1) + p[7]).stripWhiteSpace }
			{ (fixed.(v, 2) + p[7]).stripWhiteSpace }
		};
		page = { |owner, params|
			var cells = params.collect { |p|
				var id = (owner ++ "_" ++ p[0]).asSymbol, val, knob, map, unmap;
				var skew = if((p[5] > p[2]) and: { p[5] < p[3] }) { 0.5.log / ((p[5] - p[2]) / (p[3] - p[2])).log } { 1 };
				map = { |n| var v = p[2] + ((p[3] - p[2]) * (n ** skew.reciprocal)); if(p[6] > 0) { v.round(p[6]) } { v } };
				unmap = { |v| ((v - p[2]) / (p[3] - p[2])).clip(0, 1) ** skew };
				val = StaticText().align_(\center).font_(small).stringColor_(text);
				knob = Knob().fixedSize_(54 @ 54).mode_(\vert).color_([panel, hot, Color.gray(0.3), text])
					.action_({ |k| self.param(id, map.(k.value)) })
					.mouseDownAction_({ |k, x, y, mod, b, clicks| if(clicks == 2) { self.param(id, self.defaults[id]); true } });
				knobs[id] = { |v| knob.value = unmap.(v); val.string = format.(p, v) };
				VLayout([StaticText().string_(p[1]).align_(\center).font_(small).stringColor_(dim)], [knob, align: \center], [val])
			};
			var rows = cells.clump(9).collect { |r| HLayout(*(r ++ [nil])) };
			View().background_(panel).layout_(VLayout(*(rows ++ [nil])).margins_(14))
		};
		win = Window("Brazen Nine", Rect(160, 200, 900, 430)).background_(bg);
		stack = StackLayout(*(self[\voices].collect { |v| page.(v[0], v[2]) } ++ [page.(\master, self[\master])]));
		show = { |i| stack.index = i; tabs.do { |b, k| b.states = [[b.states[0][0], if(k == i) { bg } { text }, if(k == i) { hot } { panel }]] } };
		tabs = (self[\voices].collect { |v| v[1] } ++ ["Master"]).collect { |name, i|
			Button().states_([[name, text, panel]]).font_(bold).action_({ show.(i) })
		};
		menu = PopUpMenu().items_(self[\presets].collect { |p| p[0] }).font_(bold).minWidth_(200).action_({ |m| self.preset(m.value) });
		play = Button().states_([["Play demo beat", text, panel], ["Stop", bg, hot]]).font_(bold).action_({ |b| self.groove(b.value == 1) });
		win.layout = VLayout(
			HLayout(StaticText().string_("BRAZEN").font_(Font.sansSerif(22, true)).stringColor_(text),
				StaticText().string_("NINE").font_(Font.sansSerif(22, true)).stringColor_(hot), nil,
				play, StaticText().string_("Kit").stringColor_(dim), menu),
			HLayout(*tabs), stack,
			HLayout(*self[\pads].collect { |p|
				Button().states_([[p.value[2], text, Color.new255(52, 50, 56)]]).font_(bold).minHeight_(52)
					.mouseDownAction_({ self.hit(p.key, 0.9) })
			})
		).margins_(14).spacing_(10);
		self[\listeners] = self[\listeners].add({ |id, v| {
			if(win.isClosed.not) {
				case { id == \preset } { menu.value = v } { id == \groove } { play.value = v.binaryValue } { knobs[id] !? { |f| f.(v) } };
			};
		}.defer });
		self[\values].keysValuesDo { |id, v| knobs[id] !? { |f| f.(v) } };
		menu.value = self[\current]; show.(0);
		win.onClose = { self.quit };
		self[\window] = win.front;
	}
);
~b9[\values] = ~b9.defaults;
~b9.start;
)
