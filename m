Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41C7606A6AD
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g4w8VMpX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJZfDTIf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D649F605E0;
	Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id trYnMlR1TS8p; Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0730A605E3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797175083;
	b=rFBBbF1iK3nzOeOyYTVG9Km2Z5LwwOn25R5Aw2m+wxyVux/b0S7bL9buSHhJ6mQr1LnT
	 MtfBwkyKvLrmGuCSkVfGlfC51qeAYEAtJ5CtDkA/GyKP71VnNb1vjb95Gmmvh+XGKHpvS
	 +R2hF4ALp8fGr0T77pbZHucOHOl/1aOUHSbWpeNIj6wIVWAACRyp82+xCOwhm+0xNx2eS
	 QT9rHqzwroplFdj81SdezelRvp/RPC2m2KOp+YslF1wiv+Jh7Nby8um0NZFiX8KrIyl9z
	 x/tGuCU7gNkzNs7ff2s09bFMNtcF2UefmosmTf79pcw55Nr7fG+/zE2zItu7ZyhwV6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175083;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4TXG3y9/HdGdirwqm2WHtpH+TNLVwqD0t2fQQ1BygtQ=;
	b=TN4p81e9Yw5j1R7A9bq5um6ZdwUPePwvoRzwiRdat95PxofF4C07HW4X9AKpyQ+2K4TH
	 /ncOH4QMVsHUKVSjUSGdsSjRY5x2K3b7iEzsEjdBwEg48poxyqWuR1VPchYWcWxFpFs1m
	 orMI9MGDmE0wv4IETYffasOo216fADM3bbO2CRsNVF3MUaONIh2nAYuPXzC2jVBP1S9zY
	 U9Zj6xfORkRki03zwOQInar18WjeSLcj3UBbYgyRUqJyNiELbJgnB5APUjvHxCvIyfRgv
	 GC9bAy5wd60sbGOzv06780lgFYdJflr5fb/BMgWv4D8QzzAGvq7hidaEjtpoqi5fM3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797175083;
	bh=4TXG3y9/HdGdirwqm2WHtpH+TNLVwqD0t2fQQ1BygtQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g4w8VMpXYdmwUlYNPo+T9i4oBhJP6WglQkOFu51Ck3VrUIqyB3UkROpgCD3uUFec/
	 tTKQkIBT9c7tlySov9xjHN7p6lNh6ePpx5qP9L5CUaI6g/yXiDevmGgk9t5O/tktRF
	 pb8DeCfTZYo5JLLhhxPqL0+zB8I0wnxJbGUX5PRCCJQC2/OaqVnolIx3/sD9A8UEcY
	 udLpfzrI+acgRl1rIfihIA3Dqa956oTioCxseDc9MV0yKFRL/B6OdhDiHDEtPCx9qJ
	 NlAMkwvSnmP98zagw0hRxSZXXwSTyLPqFLtKigXQcvqQi9aCjhm8AhbckvyrUcO0cE
	 ayAMGP6WTWi4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0730A605E3;
	Sun, 13 Dec 2026 15:18:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 44146D3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2A5FB4066A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J-acZvYYLXNj for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 15:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 34665405F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=EJZfDTIf
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 34665405F5
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:17:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8B7E66125D;
 Sun, 13 Dec 2026 15:17:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23341F00936;
 Sun, 13 Dec 2026 15:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797175078;
 bh=4TXG3y9/HdGdirwqm2WHtpH+TNLVwqD0t2fQQ1BygtQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=EJZfDTIfqFVtiy7FwZCe/Kz8tjQz44URACpt8KAjzPRSGKPy8K+usOspy4hxMUh9v
 /N0v49AULPT8jXPWJJjutcbvtt65/XZvmcI6FOr5HX++0hEeDNxcKJtErMDaSTflOa
 GAG5fAJLpFLsttCOrCtj18B/Cj26/Xl9Dr0x//7XedaQRNKvyiLc+bI+azxgJuXBal
 +SyhHRR1Ci19aNP622QduTMDO0hbhvtfSldLa+e6OQh4Tc7ABhsJ+e2cz6wWAOzOt6
 l1D1ncwYrsF9WwNDSeCeZS13VEhZw+IaRw0ipCbk/YHCYoyoKcJYWGKh7prXPyhUGp
 J6stiTuqwCW3g==
Subject: Re: [PATCH net v3 03/10] ice: stop the LAN Tx queues when
 ice_vsi_open() fails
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
Date: Sun, 13 Dec 2026 15:17:56 +0000
Message-ID: <179717507627.3136.17022585698513714543@kernel.org>
In-Reply-To: <20261209143152.1367868-4-poros@redhat.com>
References: <20261209143152.1367868-4-poros@redhat.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A failed ice_up_complete() hangs ice_vsi_open() forever, with
  RTNL held.

--

ice: stop the LAN Tx queues when ice_vsi_open() fails

This commit stops the LAN and XDP Tx queues on the ice_vsi_open() error
paths that run after ice_vsi_cfg_lan(). Without that, a later open fails
when it tries to add the same queues again. The ice_up_complete() failure
path keeps using ice_down(), then frees the IRQs and jumps past the new
Tx stop step.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index e00f3fa8e88b2..3824823a499cd 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -7533,8 +7533,14 @@ int ice_vsi_open(struct ice_vsi *vsi)
>  
>  err_up_complete:
>  	ice_down(vsi);
> +	ice_vsi_free_irq(vsi);
> +	goto err_setup_rx;

[Severity: High]

The commit message says:

  "The ice_up_complete() failure path already does it through ice_down(),
  so let it skip the new step."

Can this path actually get past ice_down()?

ice_up_complete() fails in only one place, and that is before NAPI is
enabled:

ice_up_complete() {
    ...
	err = ice_vsi_start_all_rx_rings(vsi);
	if (err)
		return err;

	clear_bit(ICE_VSI_DOWN, vsi->state);
	ice_napi_enable_all(vsi);
    ...
}

ice_up_complete() is the only caller of ice_napi_enable_all(). On this
path the q_vector NAPI instances are therefore still disabled. Their
SCHED and NPSVC bits are still set, either by netif_napi_add() or by the
napi_disable() from the previous close.

ice_down() then calls ice_napi_disable_all(). That function calls
napi_disable() on every q_vector that has rings and does not check
whether NAPI was ever enabled:

		if (q_vector->rx.rx_ring || q_vector->tx.tx_ring)
			napi_disable(&q_vector->napi);

napi_disable_locked() then waits here:

		while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
			usleep_range(20, 200);
			val = READ_ONCE(n->state);
		}

Would this loop run forever when ice_pf_rxq_wait() returns -ETIMEDOUT
during ice_vsi_start_all_rx_rings()? RTNL is held at that point, both
from ice_open()->ice_open_internal()->ice_vsi_open() and from the reset
rebuild path through ice_ena_vsi().

If so, the new ice_vsi_free_irq() and goto err_setup_rx after ice_down()
are never reached. The hang was already there with the old
err_up_complete: ice_down(vsi) code. This patch, though, depends on that
same path to clean up the Tx queues.

Could this label drop ice_down() and use the explicit steps instead?
That would mean freeing the IRQs, stopping the Tx queues and stopping
the Rx rings directly.

>  err_set_qs:
>  	ice_vsi_free_irq(vsi);
> +stop_tx:
> +	ice_vsi_stop_lan_tx_rings(vsi, ICE_NO_RESET, 0);
> +	if (vsi->xdp_rings)
> +		ice_vsi_stop_xdp_tx_rings(vsi);
>  err_setup_rx:
>  	ice_vsi_free_rx_rings(vsi);
>  err_setup_tx:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
