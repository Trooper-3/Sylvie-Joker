SMODS.Joker{ --Sylvie
    key = "sylvie",
    config = {
        extra = {
            xmult = 0.25
        }
    },
    loc_txt = {
        ['name'] = 'Sylvie',
        ['text'] = {
            [1] = 'When {C:attention}Blind{} is selected, transform {C:attention}Joker{}',
            [2] = 'to the right into a {C:red}Sylvie{}',
            [3] = '{X:red,C:white}1X{} mult, {X:red,C:white}+0.25X{} mult for every {C:red}sylvie{}',
            [4] = '{C:inactive}(Currently {X:red,C:white}X#1# {}){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["sylvie_mycustom_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        return { vars = { 1 + card.ability.extra.xmult * #SMODS.find_card("j_sylvie_sylvie") }}
    end,
    
    calculate = function(self, card, context)
        -- When a blind is selected
        if context.setting_blind and not context.blueprint then
            return {
                func = function()
                    -- Get current card pos
                    local my_pos = nil
                    for i = 1, #G.jokers.cards do
                        if G.jokers.cards[i] == card then
                            my_pos = i
                            break
                        end
                    end
                    -- Get next card
                    local target_joker = nil
                    if my_pos and my_pos < #G.jokers.cards then
                        local joker = G.jokers.cards[my_pos + 1]
                        if not SMODS.is_eternal(joker) and not joker.getting_sliced and joker.key ~= "sylvie" then
                            target_joker = joker
                        end
                    end
                    
                    -- Replaces next card
                    if target_joker then
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                target_joker:set_ability("j_sylvie_sylvie")
                                return true
                            end
                        }))
                        card_eval_status_text(target_joker, 'extra', nil, nil, nil, {message = "Transformed!", colour = G.C.RED})
                    end
                    return true
                end
            }
        end
        -- When the card's effect is actually being run
        if context.joker_main then
            return {
                -- 1 + 0.5x per Sylvie card in your jokers
                xmult = 1 + card.ability.extra.xmult * #SMODS.find_card("j_sylvie_sylvie")
            }
        end
    end
}