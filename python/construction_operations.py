"""BuildCore construction data operations samples.

Simulated demo data only. Computes CPI, SPI, RAG status and a
simple delay-cost estimate for the executive dashboard.
"""

from dataclasses import dataclass


@dataclass
class Project:
    name: str
    country: str
    budget: float
    earned_value: float
    planned_value: float
    actual_cost: float

    @property
    def cpi(self):
        return self.earned_value / self.actual_cost if self.actual_cost else None

    @property
    def spi(self):
        return self.earned_value / self.planned_value if self.planned_value else None

    @property
    def rag(self):
        if self.cpi < 0.95 or self.spi < 0.90:
            return "Red"
        if self.cpi < 1 or self.spi < 1:
            return "Amber"
        return "Green"


def delay_cost(days, daily_overhead, escalation=0):
    """Estimate the cost of a schedule delay."""
    return days * daily_overhead + escalation


PROJECTS = [
    Project("Azure Bay Villas", "India", 420, 279, 288, 268),
    Project("Meridian Heights", "India", 310, 185, 181, 171),
    Project("Palm Crown Residences", "USA", 185, 116, 126, 121),
    Project("Hudson Sky Penthouses", "USA", 240, 119, 113, 118),
    Project("Recoleta Grand Suites", "Argentina", 92, 58, 66, 64),
    Project("Puerto Madero Towers", "Argentina", 130, 60, 61, 57),
]


if __name__ == "__main__":
    for project in PROJECTS:
        print(f"{project.name} ({project.country}): CPI={project.cpi:.2f} "
              f"SPI={project.spi:.2f} RAG={project.rag}")
    print("30-day delay at 45,000/day:", delay_cost(30, 45000))
