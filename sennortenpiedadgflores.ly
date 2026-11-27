\version "2.10.0"
#(ly:set-option 'point-and-click #f)
\header {
	title = "Señor, ten piedad"
	composer = "P. Gerardo Javier Flores Cárdenas"
	tagline = "Coro Juvenil San Juan Bosco"
}
#(set-global-staff-size 20)
#(set-default-paper-size "letter")
\paper {
	#(define line-width (* 7 in))
	print-first-page-number = ##t
	ragged-bottom = ##t
	first-page-number = 1
}
global = {
	\time 4/4
}
globalTempo = {
	\tempo 4 = 95
}
\score {
	<<
		% force offset of colliding notes in chords:
		\override Score.NoteColumn #'force-hshift = #1.0

		\include "sennortenpiedadgflores-acordes.inc"
		\new StaffGroup <<
			\include "sennortenpiedadgflores-soprano.inc"
			\include "sennortenpiedadgflores-mezzo.inc"
			\include "sennortenpiedadgflores-tenor.inc"
		>>
		\new StaffGroup <<
			\include "sennortenpiedadgflores-violin.inc"
			\include "sennortenpiedadgflores-viola.inc"
			\include "sennortenpiedadgflores-cello.inc"
		>>
	>>

	\layout {
		\context {
			%\RemoveEmptyStaffContext
		}
	}
}
