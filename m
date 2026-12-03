Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A53606A33B
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 08:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PRdoGZAZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR/mYWda
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5348540A98;
	Thu,  3 Dec 2026 08:02:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F9gNJzhi-EvZ; Thu,  3 Dec 2026 08:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 67EC540A3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796284923;
	b=Jpz2ns9uNpjx0hsdMZOf0g3qAFYJh4P2l+ReClVLv6TndQGUrkrIjhpls1pX8kNdwhRv
	 FyRlPoIapxUOYFAGXS3BhYd60hB6ILKrdN9e8zj63RXKzYo1WLqfMYjXFSUSA6Q0gSxHX
	 b79A4EyojNPx5+mR+pwDG6vaCN9RStr6OLii7K0Pw4CY5HUr2Z33Y1erCRK70bIG5Fd/4
	 1vnkth8qGGo/CAC69dWDIX7hJOEx+3oQYV3nUBTyn0fA5oHAlh9AMLOFVY3Suv/syy79V
	 D9EEpYJXV8mgqXMsXs7z3BMmLuZlSapoOVQ7LOY/AOP+bDwdz5swHWUDTv6TOS1MtaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796284923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KwpkX2EDctBhuVAJN8HVSKtiel3MPAYg9ISpj/RLjkw=;
	b=ZK7/g5jZ+5c5akKvabRTv3t12ltHLguN/7dYO9s+LElsX7o48w3CgPw+7AnYUndbW/it
	 t8dmu0gAYuj4f8i6j5KK/YQ1ck6p4CEGGUjp6ONoJlaEvJ3CNWhkDu+2x3OE5SB4YcFi5
	 WWM6ooJ+JW03auawblqqeN8Uz3xDZvS0SVfqrdipvRvSOGaHfeOkM4qsq/5MBIrswMzVj
	 QC+D8jChxxXXojP9n6ge6vmFJehzGJXxnhVTVEKDfBLvxeZ8yIGka+wmV40i1hYssvo1u
	 qDBCBM5UEGMPoZIZZqMJ6hifaQbaM3DvYeF3IIjxRYfWUF2AFbGfFsoIzMPgYqNFLzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796284923;
	bh=KwpkX2EDctBhuVAJN8HVSKtiel3MPAYg9ISpj/RLjkw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PRdoGZAZMjJCwE0mM7tKU3MoV6NIET7mvHsO99IupWNRYXsTlQS2iFcD54snQJmTv
	 2PeVrapdInrmqsdmNX/EnOTPByKnN/+r+pj62cSiawrtQA++ODYGuASxqJ4Qjr0ii8
	 MO8V/D1jmpVtRvEEUvDkmsJsRQNl0w65GHAd6A9HkF0a+llA8zF8y+eIiLwzZljzag
	 k6o1N+aSs/AaLJAqlU+GkPfEqIGo8xW+BR8r+U3Sj4iFrgLpBH5OP8t38C9ikFHAsI
	 RwSvnUTTdb+FGIAYZr0v1nEtCDIIxDiDSU5Tb3v7F24PAH+tqiHCoGAY+8GnNIf0RM
	 AxF/PhbkQMCyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67EC540A3C;
	Thu,  3 Dec 2026 08:02:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3FE0F33E
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:02:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 319F68624A
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NmHTpADcuiXA for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 08:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E579886248
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZR/mYWda
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E579886248
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:01:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 48D024391D;
 Thu,  3 Dec 2026 08:01:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15791F00899;
 Thu,  3 Dec 2026 08:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796284919;
 bh=KwpkX2EDctBhuVAJN8HVSKtiel3MPAYg9ISpj/RLjkw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=ZR/mYWda3/G+pr/SjVNTGuD0gQHGLVPW6x7C+zov9xgNjqpXQ3DUj3VF2ufdVgdjq
 D50SCB/KFHbt2bVAIKAG34gu8KEG3i55YMfDYVjcZ1+UKooGDXXVDosP14y4YtPMIV
 UzU1jTab6bKASlLOaCNq42d8w9yYIa5z0SSph7upNq8rJ4cL7ijuQ5SBeVTaQtWM1S
 6KKP1xlYzF1dCpchtQsUS7dA4Vj2qLPli0COqWLeRrTsZH/INfrZKcKRc2rJxR4AHw
 gdwI9XQYAF1uvSRuK4PQz5DXvktj8dGf7ZbLk87H7jC+JhX7YBbawSU0X0NraKgjhD
 5wn9jG1H+sN4w==
Subject: Re: [PATCH net v7 3/4] ice: resync uplink filters after a switchdev
 session
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksandr.loktionov@intel.com, horms@kernel.org,
 michal.swiatkowski@linux.intel.com, grzegorz.nitka@intel.com,
 pmenzel@molgen.mpg.de, wojciech.drewek@intel.com,
 marcin.szycik@linux.intel.com, martyna.szapar-mudlaw@linux.intel.com,
 ivecera@redhat.com, alice.michael@intel.com, jacob.e.keller@intel.com,
 jbrandeb@kernel.org, patryk.holda@intel.com, sx.rinitha@intel.com,
 aaron.ma@canonical.com, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 08:01:57 +0000
Message-ID: <179628491749.3146.14362879400914207891@kernel.org>
In-Reply-To: <20261202071642.2527605-4-poros@redhat.com>
References: <20261202071642.2527605-4-poros@redhat.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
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

- [Medium] The patch adds two new critical sections in
  drivers/net/ethernet/intel/ice/ice_eswitch.c that use the ICE_CFG_BUSY…

--

ice: resync uplink filters after a switchdev session

This patch adds an ICE_VSI_ESWITCH_UPLINK bit so the eswitch owns the
uplink promisc configuration during a switchdev session. When the session
ends, it queues a full filter sync so the uplink is programmed again from
the netdev flags. It also adds a barrier in ice_set_rx_mode() and changes
how ice_vsi_sync_fltr() handles multicast promisc and VLAN pruning.

> diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
> index 44ef1fcfc6e4a..e91f126bc8a67 100644
> --- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
> +++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
> @@ -10,6 +10,34 @@
>  #include "devlink/devlink.h"
>  #include "ice_tc_lib.h"
>  
> +/**
> + * ice_eswitch_resync_uplink - hand the uplink filters back after switchdev
> + * @uplink_vsi: the uplink VSI
> + */
> +static void ice_eswitch_resync_uplink(struct ice_vsi *uplink_vsi)
> +{
> +	struct ice_pf *pf = uplink_vsi->back;
> +
> +	while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))
> +		usleep_range(1000, 2000);
> +

[ ... ]

> +	clear_bit(ICE_VSI_ESWITCH_UPLINK, uplink_vsi->state);
> +	set_bit(ICE_VSI_PROMISC_CHANGED, uplink_vsi->state);
> +	set_bit(ICE_VSI_UMAC_FLTR_CHANGED, uplink_vsi->state);
> +	set_bit(ICE_VSI_MMAC_FLTR_CHANGED, uplink_vsi->state);
> +	clear_bit_unlock(ICE_CFG_BUSY, uplink_vsi->state);
> +
> +	set_bit(ICE_FLAG_FLTR_SYNC, pf->flags);
> +	ice_service_task_schedule(pf);
> +}
> +
>  /**
>   * ice_eswitch_setup_env - configure eswitch HW filters
>   * @pf: pointer to PF struct
> @@ -28,6 +56,15 @@ static int ice_eswitch_setup_env(struct ice_pf *pf)
>  		if (ice_down(uplink_vsi))
>  			return -ENODEV;
>  
> +	/* the eswitch owns the uplink promisc config until the resync */
> +	while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))
> +		usleep_range(1000, 2000);
> +	set_bit(ICE_VSI_ESWITCH_UPLINK, uplink_vsi->state);
> +	/* drop a pending sync, the address lists are unsynced below */
> +	clear_bit(ICE_VSI_UMAC_FLTR_CHANGED, uplink_vsi->state);
> +	clear_bit(ICE_VSI_MMAC_FLTR_CHANGED, uplink_vsi->state);
> +	clear_bit_unlock(ICE_CFG_BUSY, uplink_vsi->state);
> +

[Severity: Medium]
Both new sections, in ice_eswitch_resync_uplink() and
ice_eswitch_setup_env(), use ICE_CFG_BUSY in uplink_vsi->state as a
sleeping lock. They take it with a test_and_set_bit()/usleep_range() poll
loop and drop it with clear_bit_unlock().

Could a real lock be used here instead of a hand-built bit lock?

The new ownership handoff depends entirely on this bit for mutual
exclusion. That covers publishing ICE_VSI_ESWITCH_UPLINK, dropping the
pending UMAC/MMAC syncs and the resync when the session ends. Lockdep
can't see the bit, it has no owner tracking or fairness, and the
acquire/release ordering has to be built by hand.

The ordering is already hard to keep consistent. This version had to
switch ice_vsi_sync_fltr() to clear_bit_unlock(), but other holders of the
same bit still release it with a plain clear_bit():

drivers/net/ethernet/intel/ice/ice_main.c:ice_vlan_rx_add_vid() {
    ...
finish:
	clear_bit(ICE_CFG_BUSY, vsi->state);
    ...
}

ice_vlan_rx_kill_vid() does the same.

There doesn't appear to be a concrete deadlock among the current holders:
ice_vsi_sync_fltr() from the service task, the VLAN ndos under rtnl, and
the devlink path here. But lockdep would not catch a future lock ordering
problem in these sections.

Would a per-VSI mutex around the filter and promisc state give the same
exclusion, with proper acquire/release semantics? These sections are still
there in the last patch of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202071642.2527605-1-poros%40redhat.com
