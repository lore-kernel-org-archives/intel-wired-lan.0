Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B38606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 03:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iQ4iPvec;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlSMziUx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 715588710A;
	Thu,  3 Dec 2026 03:01:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zxBcJ6bsnDBa; Thu,  3 Dec 2026 03:01:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DA1F86BC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796266881;
	b=bOZ5gdDP6SFd35nhqJ4SOh+6/TxGS1mY7P/pymAos6yRCCbhPBXh86I4gi2o1hkEUgSS
	 /1EuUC7/YIJsmPvD1jvQOJHOgxo7z91U8a3QH47ClAjEyOo+ViPju/AffdVrebWh+yn4x
	 +wqDHlgxwjr/qroHOGcD1Pcimrs3u9UWY3O6VC7I9VA+4Xthr8cUviwOU+r418PpbfU0o
	 Pb7gbo3MsCqFRxHl47iJCiUE99ipVQr7GI8nwmgJBM3grfhIicjI6R7BrmdTGFfzDvb7x
	 sJd9LKfLJEif7S//b0oPgNnzE28FLpBx9yjU9hvmAgFLJYTuUcZONqAWDKkiXGEDYGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796266881;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ITeQTQ7kRcDBFlw/yGgnKe+zxFsexMd+sNk71gUDz00=;
	b=lkQYfyIxtoVDU30TtuQOHzCnmdIO6Ul9RzjHQ1kk1HLWs8abTcT1TYw7vNL2pJE3OQIl
	 xVNB58wuA+9HzqOIcJp3mbjvWR0w73kXUR0W5Z+Pi3QF9VlC2nfvBMGxpCpT4LgWbLy1i
	 BrctEY6Ev9wVlhfNnjDWPX/y/Il0JXYDUkcUrBalfyiGHmPqSNm0a3HiXA2fRFcdMQBMi
	 KyRc05GHo0B1/YoZ2urutz6XPFV9aYurG3Y+o7N1yWB4Xf0SyQRRkYHG675FpIfyyDSyE
	 6KS1p43kwAxpCjrscVsWsC21dOLISSS1y9L1NtyjhNfxDaVDEGLz1tUmUMsZ9mU7wCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796266881;
	bh=ITeQTQ7kRcDBFlw/yGgnKe+zxFsexMd+sNk71gUDz00=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iQ4iPvecj2Gsk5KTEIfL36HCh4XeZU3NBjQo4kckB3vUrC7OJ50FGvpHt/xRK29sZ
	 0NHkBFnI+SVKAoFMLO75slnSBA72ygK2L5slONcTpk7LLR+R/vw28yC6UnhqM1VHFY
	 TrmB9r5rQLkAlLxO2a3LkwX/7waaf+M+cbzF5WcKaWHKIxXYpNNUHnJJDeQ/MXslI3
	 +mmKFdVUN7wzFO9cVKAmRfgQ6Mqhc6pff7k+r76J1iJBwneWGQscCNqPkSY4KXn/fP
	 mV3cMMcqgI1jHu5bO0S4CxuTc31jykzfx15/5o2ryKCxdrGazxp0K8QghOwawi3fhe
	 PVAsoZ2ooimiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DA1F86BC7;
	Thu,  3 Dec 2026 03:01:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1ACD93DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:01:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01037616A3
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:01:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fl4MDNmWt3e1 for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 03:01:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B217F6167D
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NlSMziUx
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B217F6167D
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:01:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8020C60AA3;
 Thu,  3 Dec 2026 03:01:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ADF21F000C1;
 Thu,  3 Dec 2026 03:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796266876;
 bh=ITeQTQ7kRcDBFlw/yGgnKe+zxFsexMd+sNk71gUDz00=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=NlSMziUxWMRgY6jlV0rygG6ZLpi4dXVntDqZ6bAYYdsI/lw9tugWLMl22v+O7ipPv
 X5sWFa78ETgH+Ls95dZJ257PVm3Uj7FSN5DFSv1CEvTIfhBjydBiQpwt5owNJcOgwx
 HMaMU8NIGYNODe0YbVjBpPg3y0meGz1MHglSoW6JCGvh/ZzOsh8kRkUo09/uEDE2Nh
 H4tY9L1cFKqG4MyqDLPkoeerswVEJpS+tT39+VmG78ENtbxDWh+crUSUpRfZSFdUhm
 Gm8+hwfx3JnwrhGSDg1g3FmWtMM/6VGNM5Li+PQ8xTsSUJyDEJRKNaeOnhtSxJvgh1
 bG1BzBPVj2Agg==
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
From: netdev-bot+sashiko@kernel.org
To: an.wu@canonical.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Date: Thu, 03 Dec 2026 03:01:15 +0000
Message-ID: <179626687510.3146.6763876873112708512@kernel.org>
In-Reply-To: <20261202021543.119996-1-an.wu@canonical.com>
References: <20261202021543.119996-1-an.wu@canonical.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message and the diff do not match.
- [Medium] The message describes symptoms only: a first link-up at "1000
  Mbps Half Duplex", a link flap, then "1000 Mbps Full Duplex" with no…
- [Medium] The patch adds a DMI quirk for a user-visible regression (no
  usable link or DHCP after cable hot-plug) but has no Fixes: tag and no…

--

e1000e: add Dell Pro 14 systems to disable K1 list

This commit adds three Dell DMI entries to disable_k1_list in e1000e:
Dell Pro 5 14 P514270, Dell Pro 7 14 2-in-1 P704270 and Dell Pro
Precision 5 14S PW514270. A match sets FLAG2_DISABLE_K1 by default. The
commit message describes a link problem after cable hot-plug on the
P514270 with an NVL I219-LM.

> Signed-off-by: ChunAn Wu <an.wu@canonical.com>

[Severity: Medium]
Should this have Fixes: and Cc: stable tags?

disable_k1_list was added by commit 578294b8b60d ("e1000e: Reconfigure
PLL clock gate timeout and re-enable K1 on Meteor Lake"). That commit
re-enabled K1 by default for e1000_pch_mtp and newer. Before it, commit
3c7bf5af21960 had K1 disabled by default on those parts.

The NVL I219-LM in this report maps to board_pch_ptp in e1000_pci_tbl:

	PCI_VDEVICE(INTEL, E1000_DEV_ID_PCH_NVL_I219_LM29),
		.driver_data = board_pch_ptp,

Since e1000_pch_ptp >= e1000_pch_mtp, 578294b8b60d is the commit that
turned K1 on for these systems.

The previous entry in this table, commit 1d6500523b8d, was tagged with
Fixes: 578294b8b60d and Cc: stable@vger.kernel.org. Without the same
tags, stable kernels that carry 578294b8b60d won't get this quirk through
the normal backport flow.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..7d50cbe5f249d 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
>  		},
>  	},
> +	{
> +		.ident = "Dell Pro 5 14 P514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
> +		},
> +	},

[Severity: Medium]
Is there evidence that K1 causes the symptom described for this system?

The commit message only lists symptoms. The first link-up is reported as
"1000 Mbps Half Duplex", the link flaps, then it comes back as "1000 Mbps
Full Duplex" with no DHCP lease. The message doesn't say what the patch
changes, and it doesn't show that disabling K1 fixes the problem.

A match here only causes e1000_probe() to set FLAG2_DISABLE_K1:

	/* disable K1 by default on known problematic systems */
	if (hw->mac.type >= e1000_pch_mtp && dmi_check_system(disable_k1_list))
		adapter->flags2 |= FLAG2_DISABLE_K1;

With that flag set, e1000_reconfigure_k1_params() in ich8lan.c takes this
path instead of tuning the K1 exit timeout:

	if (hw->adapter->flags2 & FLAG2_DISABLE_K1)
		return e1000_configure_k1_ich8lan(hw, false);

The previous addition to this list, commit 1d6500523b8d ("e1000e: add
system to disable K1 list"), included before and after results using
"ethtool --set-priv-flags <if> disable-k1 on", plus Reported-by and Link
tags.

A half duplex negotiation followed by a flap on hot-plug also differs
from the packet loss that the earlier K1 quirks fixed. If the real cause
is something else, such as PHY or autonegotiation timing on Nova Lake,
the hot-plug problem would remain and the K1 power savings would still
be lost.

Could the commit message describe the change and include results with
disable-k1 on and off on this system?

> +	{
> +		.ident = "Dell Pro 7 14 2-in-1 P704270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
> +		},
> +	},
> +	{
> +		.ident = "Dell Pro Precision 5 14S PW514270",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
> +		},
> +	},

[Severity: Medium]
Were the Dell Pro 7 14 2-in-1 P704270 and the Dell Pro Precision 5 14S
PW514270 tested, or reported to have the same problem?

The commit message body only discusses the Dell Pro 5 14 P514270. The
plural "Dell Pro 14 systems" in the subject is the only hint that other
machines are included.

A DMI match turns off K1 by default on these machines through
e1000_probe(). Commit 578294b8b60d re-enabled K1 because disabling it
"caused an increase in power consumption". These two entries would
therefore cost power on systems that have no documented issue.

Could the message list each affected system and say how each one was
confirmed?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202021543.119996-1-an.wu%40canonical.com
