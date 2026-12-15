Extension { #name : 'Number' }

{ #category : '*Bloc5' }
Number >> constrainFrom: low to: high [
	"p5js constrain(n, low, high): the receiver, kept between low and high.
	 Example: 15 constrainFrom: 0 to: 10  =>  10"

	^ (self max: low) min: high
]

{ #category : '*Bloc5' }
Number >> lerpTo: stop amount: amount [
	"p5js lerp(start, stop, amt): the receiver is start; amount 0 gives start, 1 gives stop.
	 Not clamped. Example: 10 lerpTo: 20 amount: 0.5  =>  15"

	^ self + ((stop - self) * amount)
]

{ #category : '*Bloc5' }
Number >> magnitudeWith: other [
	"p5js mag(x, y): the length of the vector (receiver, other).
	 Example: 3 magnitudeWith: 4  =>  5.0"

	^ ((self * self) + (other * other)) sqrt
]

{ #category : '*Bloc5' }
Number >> map: anArray [
    | low1 high1 low2 high2 result lo hi |
    low1 := anArray first.
    high1 := anArray second.
    low2 := anArray third.
    high2 := anArray fourth.
    result := low2 + (((self - low1) / (high1 - low1)) * (high2 - low2)).
    lo := low2 min: high2.
    hi := low2 max: high2.
    ^ (result max: lo) min: hi
]

{ #category : '*Bloc5' }
Number >> norm: anArray [
	"Map the receiver from range #(start end) to a value between 0 and 1.
	 Not clamped — out-of-range inputs produce out-of-range results.
	 Example: 2 norm: #(0 10)  =>  0.2"

	| start end |
	start := anArray first.
	end := anArray second.
	^ (self - start / (end - start)) asFloat
]

{ #category : '*Bloc5' }
Number >> smoothstepFrom: edge0 to: edge1 [
	"smoothstep: 0 at or below edge0, 1 at or above edge1, an S curve between (3t^2 - 2t^3).
	 Example: 5 smoothstepFrom: 0 to: 10  =>  0.5"

	| t |
	t := ((self - edge0) / (edge1 - edge0) constrainFrom: 0 to: 1).
	^ t * t * (3 - (2 * t))
]
