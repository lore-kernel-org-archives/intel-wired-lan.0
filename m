Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCF7606A32E
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 15:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ES2bvbc/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV+5Kyox
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F24C80D2D;
	Sun, 13 Dec 2026 15:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jVXRZ0P0yG6E; Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A1A1880D35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797175087;
	b=k9pBRqxWjYzHpLLFBLSHVCLf5GhldYP0cy1HBdjBWc3CEfOnpSKHy5PA19AQM9PWA0Cq
	 S7vYypYomi0++L4FgdgwGiRRhtAoIMIbYq8/+K7BLgB//wC4Wy+Xv5Z3HnbNszgvbXUxF
	 14GcmfsMkVUT01r9LPC2AAqk0DiyxMxmSB0GMG7P43UhC6UhcQSzhuBYfRi1vMlGkZrtm
	 k2W/ABoBJMGi6R091cnyMzpM5Ns/cTqiFgdIYrzwJcRfjPWEUxZaiwcbRBNJ5jv8dx4o2
	 Sf56jzE/OWFU+3CunqnEVta0jSm4yv0UFcoah/ndOVG/0IR0bC85qVmm/QwKKqORDIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nFHEHf6ZoO7yI68w2Mc5mokUZ482lugJbryWBS3W3xw=;
	b=ILUB8FkW3XzBgkGMmSb48Fq4Q9nflHpDJF+uTLkwmI6B7x2ltJMy869vVVvmxPx7Onpe
	 clUIzkGhLrjEhYPdCiHklQQzUk4zEv8jxRT0b2RVvoyNs3wfVkojeL+eHD2vHxSmTdXwS
	 FKoGWPUsmkSesfJRbP+U48ld9KogmMk82KLkdjRX69McaixsXQ1gBOuHTC6tK4T0Gl2U1
	 DFuUQQ6yMWoFJrDcK/Nr3pG+tnbG8zuBx1nzPgeUfVRfk04Vv9H8z35LVqkZTYzULeVDZ
	 lTmupuPdQ+GOmvpRq4pjb6+mZfeXDXjHg33YF4MGQfR2gPIZBrZ1NLlnXJ5Xx6EVmKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797175087;
	bh=nFHEHf6ZoO7yI68w2Mc5mokUZ482lugJbryWBS3W3xw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ES2bvbc/Row9xq2v5fLW9R7uKDpJL5YsQl4BgDr5c1EFWn9Y28On5SbFg8PGlC1u7
	 hz2g+ekGMAbituDzYTzeb46IKgNiKY5j8qq5WOZw/ErK0JDk39T0Li2te/wNg6nhbT
	 yoAEgLtoxOqVhfhqc5UGmoDnsCjlhKEsguEY7cydIBfEeLIACr1UnpQbTqwpdRIGaG
	 ZTW5XutngG5zg3wRUTrb4SWppbrCUmMvH6yl9nmzNwTU/yqMYgGcv58MEYCr+jicmR
	 FJDweMCbO9mYCQPom/sYg3LoyKH1VcpDX4H7tSTyOJ4Dl1hUpECDSino9WTyT1Ox5V
	 rsPVFsiAzNVQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1A1880D35;
	Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 62F2DD3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 54AB44066A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KzgPBPox6RtX for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 15:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 37B44405F5
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=hV+5Kyox
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 37B44405F5
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C61D613FB;
 Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23EC1F01567;
 Sun, 13 Dec 2026 15:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797175082;
 bh=nFHEHf6ZoO7yI68w2Mc5mokUZ482lugJbryWBS3W3xw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=hV+5Kyox08uShpo7xxfnhUgACItqIER5yXC6NsRKliS/aWLPipdD64vtyilpgNlyX
 URZbVBiqitVfrznfndnUfqeVmO1n/iOLAwayNbAFbJMiH/DchO0vxENsnUzKaCqD2S
 fsS+m7fwGnTCd50rY/KRzJSFmme8L5kD7YKRCAsfrET5CNZ3vn+lwNT+pEHYR2rstQ
 +k0zRmRgO5OKNYxC5/2zkSCOtI9iF8DSvgI/qNI/hW9NwfkiVvvDucWZftcm0e5IvS
 9CUqBGgGy+Wef7dCngHnuVr3dpbOg3wvlb0YAcOAZy6CiNaUrPchza2erQtVU4wrp/
 JbzQf3o4w7Vaw==
Subject: Re: [PATCH net v3 07/10] ice: take the switch rule AQ error from the
 response descriptor
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, alexander.nowlin@intel.com, 
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:18:00 +0000
Message-ID: <179717508050.3136.6263041924391548719@kernel.org>
In-Reply-To: <20261209143152.1367868-8-poros@redhat.com>
References: <20261209143152.1367868-8-poros@redhat.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ice_vsi_sync_fltr() now takes the MAC-filter-overflow (forced
  promiscuous) branch only when err == -ENOSPC.

--

ice: take the switch rule AQ error from the response descriptor

This patch makes ice_aq_sw_rules() read the AQ error from the returned
descriptor instead of the shared hw->adminq.sq_last_status, and only
when the command failed. A firmware ENOSPC on add_sw_rules is now
translated to -ENOSPC, and ice_vsi_sync_fltr() checks err == -ENOSPC
instead of sq_last_status before it enters the MAC filter overflow
handling.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 5a4afb2667020..ea2bac7df4ac7 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -383,7 +381,7 @@ static int ice_vsi_sync_fltr(struct ice_vsi *vsi)
>  		 * should go into promiscuous mode. There should be some
>  		 * space reserved for promiscuous filters.
>  		 */
> -		if (hw->adminq.sq_last_status == LIBIE_AQ_RC_ENOSPC &&
> +		if (err == -ENOSPC &&
>  		    !test_and_set_bit(ICE_FLTR_OVERFLOW_PROMISC,
>  				      vsi->state)) {
>  			promisc_forced_on = true;
> diff --git a/drivers/net/ethernet/intel/ice/ice_switch.c b/drivers/net/ethernet/intel/ice/ice_switch.c
> index ecd021bbc98f8..1c96414ab87ed 100644
> --- a/drivers/net/ethernet/intel/ice/ice_switch.c
> +++ b/drivers/net/ethernet/intel/ice/ice_switch.c
> @@ -1958,9 +1958,16 @@ ice_aq_sw_rules(struct ice_hw *hw, void *rule_list, u16 rule_list_sz,
>  	desc.flags |= cpu_to_le16(LIBIE_AQ_FLAG_RD);
>  	cmd->num_rules_fltr_entry_index = cpu_to_le16(num_rules);
>  	status = ice_aq_send_cmd(hw, &desc, rule_list, rule_list_sz, cd);
> -	if (opc != ice_aqc_opc_add_sw_rules &&
> -	    hw->adminq.sq_last_status == LIBIE_AQ_RC_ENOENT)
> -		status = -ENOENT;
> +	if (status) {
> +		enum libie_aq_err aq_err = le16_to_cpu(desc.retval) & 0xff;
> +
> +		if (opc != ice_aqc_opc_add_sw_rules &&
> +		    aq_err == LIBIE_AQ_RC_ENOENT)
> +			status = -ENOENT;
> +		else if (opc == ice_aqc_opc_add_sw_rules &&
> +			 aq_err == LIBIE_AQ_RC_ENOSPC)
> +			status = -ENOSPC;
> +	}

[Severity: Medium]
Can ice_vsi_sync_fltr() still skip the forced promiscuous fallback when
the ENOSPC comes from some other command on the MAC add path?

Only add_sw_rules gets the -ENOSPC translation here. Suppose the MAC
already has a rule on another VSI, for example a multicast address
shared by the PF and its VFs. The add then goes through:

ice_fltr_add_mac_list()->ice_add_mac()->ice_add_rule_internal()->
    ice_add_update_vsi_list()

ice_add_update_vsi_list() sends two other commands:

    status = ice_create_vsi_list_rule(hw, &vsi_handle_arr[0], 2,
                                      &vsi_list_id,
                                      new_fltr->lkup_type);
    if (status)
        return status;
    ...
    status = ice_update_pkt_fwd_rule(hw, &tmp_fltr);

The path ice_create_vsi_list_rule()->ice_aq_alloc_free_vsi_list()->
ice_aq_alloc_free_res() sends alloc_res and returns its status
unchanged. ice_update_pkt_fwd_rule() and ice_update_vsi_list_rule() send
ice_aqc_opc_update_sw_rules.

If firmware returns ENOSPC for either one, ice_sq_send_cmd() reports it
as -EIO:

    if (!status && retval != LIBIE_AQ_RC_OK)
        status = -EIO;

The old sq_last_status check also caught ENOSPC from these commands, as
long as no other command overwrote the field first. With the
err == -ENOSPC check, these failures now take the out label. That sets
the FLTR_CHANGED bits again, and ice_sync_fltr_subtask() then sets
ICE_FLAG_FLTR_SYNC again:

    if (pf->vsi[v] && ice_vsi_fltr_changed(pf->vsi[v]) &&
        ice_vsi_sync_fltr(pf->vsi[v])) {
        /* come back and try again later */
        set_bit(ICE_FLAG_FLTR_SYNC, pf->flags);
        break;
    }

Would the same failing add, and its "Failed to add MAC filters" message,
then repeat on every service task run? It also looks like
ICE_FLTR_OVERFLOW_PROMISC would never be set, so the VSI would not
receive traffic for that address.

The driver source doesn't show whether firmware reports VSI list
exhaustion or update_sw_rules failures as LIBIE_AQ_RC_ENOSPC. If it can,
would it make sense to carry the descriptor's AQ error through the
alloc_res and update_sw_rules paths as well? Another option is to report
the failing command's AQ error back to ice_vsi_sync_fltr().

>  
>  	if (!status) {
>  		if (opc == ice_aqc_opc_add_sw_rules)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
