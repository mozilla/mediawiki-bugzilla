<?php

    // The native REST API returns single-person fields (assigned_to, creator,
    // qa_contact) as an object, and 'cc' as a list of person objects. Normalize
    // both to a list so we can render them uniformly.
    if (is_array($data) && array_key_exists(0, $data)) {
        $people = $data;          // list of person objects (e.g. cc)
    } else {
        $people = array($data);   // single person object or scalar
    }

    $rendered = array();
    foreach ($people as $person) {

        if (is_array($person)) {
            $rn = '';
            $n  = '';

            if (isset($person['real_name']) && !empty($person['real_name'])) {
                $rn  = '<span class="bugzilla-field-' . $field . '-real_name">';
                $rn .= htmlspecialchars($person['real_name']);
                $rn .= '</span>';
            }

            if (isset($person['name']) && !empty($person['name'])) {
                $n  = '<span class="bugzilla-field-' . $field . '-name">';
                $n .= htmlspecialchars($person['name']);
                $n .= '</span>';
            }

            $out = empty($rn) ? $n : $rn;

            // Special case for "nobody"
            if (isset($person['name']) && (empty($person['name']) || $person['name'] == 'nobody')) {
                $out = '';
            }

        } else {
            $out = htmlspecialchars((string)$person);
        }

        if ($out !== '') {
            $rendered[] = $out;
        }
    }

    echo implode(', ', $rendered);
?>
