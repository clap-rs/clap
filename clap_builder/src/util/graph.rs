#[derive(Debug)]
struct Child<T> {
    id: T,
    children: Vec<usize>,
}

impl<T> Child<T> {
    fn new(id: T) -> Self {
        Self {
            id,
            children: vec![],
        }
    }
}

#[derive(Debug)]
pub(crate) struct ChildGraph<T>(Vec<Child<T>>);

impl<T> ChildGraph<T>
where
    T: Sized + PartialEq + Clone,
{
    pub(crate) fn with_capacity(s: usize) -> Self {
        Self(Vec::with_capacity(s))
    }

    pub(crate) fn insert(&mut self, req: T) -> usize {
        self.0.iter().position(|e| e.id == req).unwrap_or_else(|| {
            let idx = self.0.len();
            self.0.push(Child::new(req));
            idx
        })
    }

    pub(crate) fn insert_child(&mut self, parent: usize, child: T) -> usize {
        assert!(parent < self.0.len(), "parent index out of bounds");
        let c_idx = self.insert(child);
        if !self.0[parent].children.contains(&c_idx) {
            self.0[parent].children.push(c_idx);
        }
        c_idx
    }

    pub(crate) fn iter(&self) -> impl Iterator<Item = &T> {
        self.0.iter().map(|r| &r.id)
    }

    pub(crate) fn contains(&self, req: &T) -> bool {
        self.0.iter().any(|r| r.id == *req)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn insert_child_deduplicates_existing_node() {
        let mut graph = ChildGraph::with_capacity(4);
        let a_idx = graph.insert("a");
        let group_idx = graph.insert("group");

        let child_idx = graph.insert_child(group_idx, "a");
        assert_eq!(child_idx, a_idx);
        assert_eq!(
            graph.iter().copied().collect::<Vec<_>>(),
            vec!["a", "group"]
        );

        // Inserting the same child edge again does not duplicate the edge or node.
        let child_idx_again = graph.insert_child(group_idx, "a");
        assert_eq!(child_idx_again, a_idx);
        assert_eq!(graph.0[group_idx].children, vec![a_idx]);
    }
}
