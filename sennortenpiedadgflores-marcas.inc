\context ChordNames \chords {
	$(if (>= (cadr (ly:version)) 24)
		#{ \set Score.rehearsalMarkFormatter = #format-mark-box-numbers #}
		#{ \set Score.markFormatter = #format-mark-box-numbers #})

	% intro
	\mark \default
	\skip 1*2

	% Sennor, ten piedad...
	\mark \default
	\skip 1*8

	% Cristo, ten piedad...
	\mark \default
	\skip 1*8
	\skip 1*1

	% Sennor, ten piedad...
	\mark \default
	\skip 1*8
	%\skip 1*1
}
