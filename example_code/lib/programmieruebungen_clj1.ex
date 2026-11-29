defmodule Clojure1 do
  @moduledoc """
  Übungen zu Clojure 1
  """

  @doc "Aufgabe 2a"
  def aufgabe_2a do
    laenge = 3
    breite = 4

    %{
      flaeche: laenge * breite,
      umfang: 2 * (laenge + breite),
      diagonale: :math.sqrt(laenge * laenge + breite * breite)
    }
  end

  @doc "Aufgabe 2b"
  def aufgabe_2b do
    laenge = 3
    breite = 4
    hoehe = 5

    %{
      volumen: laenge * breite * hoehe,
      oberflaeche: 2 * (laenge * breite + laenge * hoehe + breite * hoehe)
    }
  end

  @doc "Aufgabe 2c"
  def rechteck(laenge, breite) do
    %{
      flaeche: laenge * breite,
      umfang: 2 * (laenge + breite),
      diagonale: :math.sqrt(laenge * laenge + breite * breite)
    }
  end

  @doc "Aufgabe 2c"
  def quader(laenge, breite, hoehe) do
    %{
      volumen: laenge * breite * hoehe,
      oberflaeche: 2 * (laenge * breite + laenge * hoehe + breite * hoehe)
    }
  end
end
