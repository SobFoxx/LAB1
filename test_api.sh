echo "Testing add (1+2):"
curl -s "http://localhost:5000/add?a=1&b=2" && echo

echo "Testing subtract (5-3):"
curl -s "http://localhost:5000/subtract?a=5&b=3" && echo

echo "Testing multiply (4*7):"
curl -s "http://localhost:5000/multiply?a=4&b=7" && echo

echo "Testing divide (10/2):"
curl -s "http://localhost:5000/divide?a=10&b=2" && echo

echo "Testing divide by zero (10/0):"
curl -s "http://localhost:5000/divide?a=10&b=0" && echo
