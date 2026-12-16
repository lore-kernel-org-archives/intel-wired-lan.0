Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC88D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 15:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PjO9XI64;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxb5/N3y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 970C840FCD;
	Wed, 16 Dec 2026 15:40:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id olP0hAfMZ3Qj; Wed, 16 Dec 2026 15:40:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC62640FCE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797435641;
	b=g9vq84sN9Q+n9RQeMCgobxbM7lrFGH834BXubX7uqDdfDL4UcJ6umpveDSDB2pgRMVSq
	 VimIRsg60LPKfz3MCNCLnioXFAqS9vBA3LN8nMB+koDOuUmzJqDPLlD6ckYDbMCBPBT2H
	 Vd+F9Es8FtK8QAalfETY6u7BSWXPSaWpfZS1Bw8XfdynY1FljcoQeBS/Tmx2kH06VTraf
	 vq/QdYbfm9D/uCD8zleItaGkWvSkjZcZdgkmO4USo1wartm+SPvyNL1IqAHmcmBQpNAaI
	 0LCJsD4tMoHHorgiDUc3wh1AJHauFarefhqd0XQ9IMh+t5ApDLiqPjGRq2YUCP3XHAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797435641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=xG5UqOIvoGkyBBSzqxm2uoK7FjPYmkIl5rVKcq1N2yg=;
	b=k8dPKQnp6KMBANSg+lPVNPxAYlhfDOfVi+O1hXxyRDYwC8CXqarISozX6jqCBEApGIAJ
	 DJiaCyb5q+Pu+Hcdzyq1lPMgZnfl5BW+TbxEznqV0sE/VuNkSRho1rmmK8oBuWEcbTga0
	 VpForukDERkNzu+p9z/AZUr9rpP9C0hrAaL5uFUiu9CFpDXIwKdfR5udrrUkZwA/6XoeS
	 eEax82Yh3M1VouQhdTJVB9aMBMvTE8uTDX3xJbkxovOEwaCdiLZYlQswma3ruehHWbtf8
	 StvFnqgLGFNZv8yylFbkWDi0GIMrLSLrY3m/ksLxZqNES7iHFl/MI1MnbSthohfgDmw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797435641;
	bh=xG5UqOIvoGkyBBSzqxm2uoK7FjPYmkIl5rVKcq1N2yg=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=PjO9XI64ai/yLn2ZGphgJGWWFiL4gb0qPaLOgYIgCIgQ/s5JwtZ4X7IfcVaFqeG1N
	 mrgwXK2GWW/RX7B/2AzmscxtVeIvFNsyzYiCag4TdZB8TMsbO/OwRBiylRMbUroJdd
	 0C71moPDAnH++SpomcdG3VOCSN+qe1Oqi+RbdqnIqCC93zaJyBy27MckL+SNGb6rga
	 sMg+haMOT23jtGmcfe55PkWo4tgP/hNzbtfdQJInzMdrQ5MTWrr4Ufvbro099tYkQS
	 Ad1Ce51TiT1lv02tgiVEQfBbu2IvjGHpM4O7O1toQ6Em9oFoojTifhkgHsEgI0M+cZ
	 YNiXNXgMmHlvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC62640FCE;
	Wed, 16 Dec 2026 15:40:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 33AE5372
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 15:40:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19533405F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 15:40:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7HW0d8bEcXw for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 15:40:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0531040150
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kxb5/N3y
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0531040150
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 15:40:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 658BE6299E;
 Wed, 16 Dec 2026 15:40:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099FD1F00936;
 Wed, 16 Dec 2026 15:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797435637;
 bh=xG5UqOIvoGkyBBSzqxm2uoK7FjPYmkIl5rVKcq1N2yg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kxb5/N3yj9Y7+5SQ9hAH9/GQOF41E2nHJW4rJ8ActYU9TCWndL8KRIIGf99E+jYyb
 MEsaGXwn5atmgxXW4T3kbXGKsaVTnQRQ++XhFbOId34xfRWtcZcy9lXR53LlbAmI8w
 h2fXZ/4IsWSFfNoLbB7YMcNs2Qhtpziqu9UFoyZMRmxslwYoW/F1eVcyIq4G4//XxL
 oKxZZsuAKRNH8c4yvtZ8uxDpP+oqSBdrZNc2Z6PqJerEJD/76OaAJwNWMjMjJ0G24c
 NnKXUnnN6bwRzyVMTTf8Tw9OOE7tv0a1tzxB4X51xKBrX4dvrrD2uFGnzwMrT0Od5J
 HfoGA7OWZOb1Q==
Message-ID: <sashiko-outbox-273352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: fix link stuck at 10 Mb/s after
 DMoff exit
To: "Craig I. Hagan" <hagan@amazon.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215154026.18858-1-hagan@amazon.com>
References: <20261215154026.18858-1-hagan@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:40:36 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] e1000e: subsequent LSC IRQ overwrites dmoff_at_lsc back to
  false
- [Medium] e1000e: unsynchronized dmoff_at_lsc access races between IRQ
  and watchdog
- [Medium] e1000e: dmoff_at_lsc bypassed when carrier is on and left
  stale on exit
--

commit a39282b9789760b79b5dd16aa35dfa9598984304
Author: Craig I. Hagan <hagan@amazon.com>

e1000e: fix link stuck at 10 Mb/s after DMoff exit

This commit records whether the MAC was in DMoff state during a link status
change interrupt so that e1000_watchdog_task() still runs the DMoff reset
path if DMoff has already ended before the watchdog executes.

> diff --git a/drivers/net/ethernet/intel/e1000e/hw.h b/drivers/net/etherne=
t/intel/e1000e/hw.h
> index 259b5fb8dda79..6f886090ddd94 100644
> --- a/drivers/net/ethernet/intel/e1000e/hw.h
> +++ b/drivers/net/ethernet/intel/e1000e/hw.h
> @@ -604,6 +604,7 @@ struct e1000_mac_info {
>  	bool autoneg;
>  	bool autoneg_failed;
>  	bool get_link_status;
> +	bool dmoff_at_lsc;
>  	bool in_ifs_mode;
>  	bool serdes_has_link;
>  	bool tx_pkt_filtering;

[Severity: Medium]
Can concurrent accesses to dmoff_at_lsc between the LSC interrupt handlers
and e1000_watchdog_task() race and cause DMoff recovery to be skipped?

dmoff_at_lsc is a plain bool written in hardirq context (e1000_intr_msi()
and e1000_intr()) and read-then-cleared in e1000_watchdog_task() with no
locking or atomics.  Besides the data race and non-atomic clear, a periodic
watchdog run can bring carrier up before seeing the IRQ store:

CPU0 (watchdog_task)              CPU1 (LSC hardirq)
e1000e_has_link() -> true
er32(STATUS) -> DMoff cleared
reads mac->dmoff_at_lsc =3D=3D false
                                  hw->mac.dmoff_at_lsc =3D true
                                  mod_timer(&adapter->watchdog_timer, ...)
netif_carrier_on(netdev)
...
e1000_watchdog_task()
  if (netif_carrier_ok() && link)
    goto link_up;  <-- skips DMoff recovery

The link then stays stuck at 10 Mb/s or drops jumbo frames while
dmoff_at_lsc remains stale as true.  Using atomic bit operations (set_bit()
in the LSC handlers when E1000_STATUS_PCIM_STATE is set and
test_and_clear_bit() before the netif_carrier_ok() jump) avoids both issues.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 64138bf4e8983..f1d0fb377432a 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -1800,6 +1800,7 @@ static irqreturn_t e1000_intr_msi(int __always_unus=
ed irq, void *data)
>  	/* read ICR disables interrupts using IAM */
>  	if (icr & E1000_ICR_LSC) {
>  		hw->mac.get_link_status =3D true;
> +		hw->mac.dmoff_at_lsc =3D er32(STATUS) & E1000_STATUS_PCIM_STATE;
>  		/* ICH8 workaround-- Call gig speed drop workaround on cable
>  		 * disconnect (LSC) before accessing any PHY registers
>  		 */

[Severity: Medium]
Will a second LSC interrupt arriving before e1000_watchdog_task() runs
overwrite dmoff_at_lsc back to false?

e1000e_poll() re-enables LSC interrupts via e1000_irq_enable() in softirq
well before watchdog_timer (jiffies + 1) triggers e1000_watchdog_task().
If DMoff ends and a link bounce triggers another LSC in that window, this
assignment (and the same one in e1000_intr()) clears dmoff_at_lsc to false.

e1000_watchdog_task() then skips the DMoff reset, leaving the link at
10 Mb/s or dropping jumbo frames.  Since the watchdog clears dmoff_at_lsc on
consumption, the ISRs should only latch it true when E1000_STATUS_PCIM_STATE
is set, matching hw->mac.get_link_status above it.

[ ... ]

> @@ -5317,6 +5319,11 @@ static void e1000_watchdog_task(struct work_struct=
 *work)
>  			/* Checking if MAC is in DMoff state*/
>  			if (er32(FWSM) & E1000_ICH_FWSM_FW_VALID) {
>  				pcim_state =3D er32(STATUS);
> +				/* DMoff may have ended since the LSC */
> +				if (mac->dmoff_at_lsc) {
> +					mac->dmoff_at_lsc =3D false;
> +					pcim_state |=3D E1000_STATUS_PCIM_STATE;
> +				}
>  				while (pcim_state & E1000_STATUS_PCIM_STATE) {
>  					if (tries++ =3D=3D dmoff_exit_timeout) {
>  						e_dbg("Error in exiting dmoff\n");

[Severity: Medium]
Are there watchdog and teardown paths that bypass this check and leave
mac->dmoff_at_lsc stale?

If a link outage and DMoff transition occur and the PHY regains link before
e1000_watchdog_task() runs to drop carrier, the earlier
netif_carrier_ok(netdev) && link fast path jumps straight to link_up,
skipping DMoff recovery and leaving dmoff_at_lsc set.

When e1000_watchdog_task() runs with !link or without
E1000_ICH_FWSM_FW_VALID, dmoff_at_lsc is also left true.  Because
e1000_check_for_copper_link_ich8lan() keeps mac->get_link_status true while
link is down, a later periodic poll seeing link up triggers a spurious rese=
t.

Neither e1000e_down() nor e1000e_reset() clears dmoff_at_lsc either, so a
latched flag can persist across interface teardown, suspend, or reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215154026.1885=
8-1-hagan@amazon.com?part=3D1
