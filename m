Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80929606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 09:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HUObFrLT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZALG5sT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B02A81FA9;
	Thu, 17 Dec 2026 09:32:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T8geg9C2-W13; Thu, 17 Dec 2026 09:32:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 68D7E81FAF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797499950;
	b=szlQXa0lzh7wcnELY5PmLRlS3ocDMffkPmk65So9arGfjUBtWBUWzQ/E6R8Ks8FCbqaY
	 rhZhCShfIdPu3d4ZS+4pSNk9aAun6FuR+8L6jX3ZbSQZzj7q9tYzVcEXUTD2tTzExREi9
	 WlaZABVE5yRBKOu4+d5qlKcHOgcuqbjQgEJMn8KZHd+EkJ8Ag7T+mjIBTUI2cJO+29KRA
	 lRJcvU+UQS90E+wsi5QXJg9CsV6GbuxMC0qqtaACb28V/Ey9X1yn+ijLp3GzNZL3WUD0J
	 BGFdxdJ/0w9JEX03nulTj5bGci+dPi7n5Gn5YxHmY+8gakMxp5IgSmm6lieX0hG9fZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797499950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BLS7ndDYGe1KkYAIevtaZyVHtwu4+QVXxASFranYlcI=;
	b=A23VIpDOKrHBjKYp3jv8m4HwhzCLNnbvzNUYLyVqu5DZHtvIoGc009dtD7torpFKpnEm
	 W20lAFWmhnsrlZkI2bjRsgdBPfCqmS6AvXsuVvaCvClTZjd0rLxXNwPSRkvkNOl0mmeUz
	 LuOPz/OewMbgNolqWktTasnyiuInQX9fHUWceoBM4SFGl6asUaJKPXUQPboURJbBSc1Z7
	 csegSzC77WYvZFsVP+XE8oSw6YRITbD/MK9wEa28yILuw1HrT/boBdldLOPjQd8raXenD
	 WMVMJRSm8eM/aDDHJarlRStCUvKrmDPARNa7WjTINae4Nzx0AfttXJI/C6MNFXs0rxQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797499950;
	bh=BLS7ndDYGe1KkYAIevtaZyVHtwu4+QVXxASFranYlcI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HUObFrLTZjKU+fQx9JoaM/wZQGTkGufF6djgXY01gxCzbnvyhC1qDFGtLfUcmgkuL
	 8BMMcGE8W1Z1DZBYoLhDTzw8GnmJRC2iH1piSs+ggugtOS0SwwQnDsp4JDUJh7czXn
	 bQkKQ3pSRhRDYdSE5TolJTn7nT2j5Jw4ANUrHyA4qL9sO6jLDPvwYp26HH4nEwIkU7
	 mhXisMWnki1vNHDc/fkaH41zi71siioxdm+EohHiVDvEVV2XNdQq0pcXPs8LM62QLX
	 7fQNUfM40qigtgeiu5tNrpRN+Kp/zO8E6p3mVxJJVhojH5MxRFjTV8GXsRvWqxnZn6
	 di1cJWQCUPSCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68D7E81FAF;
	Thu, 17 Dec 2026 09:32:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2514FD3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:32:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 169CD406E7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:32:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xM1iv_PcGdhj for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 09:32:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 236B54067E
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=lZALG5sT
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 236B54067E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 09:32:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4C81E452A5;
 Thu, 17 Dec 2026 09:32:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91581F01565;
 Thu, 17 Dec 2026 09:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797499947;
 bh=BLS7ndDYGe1KkYAIevtaZyVHtwu4+QVXxASFranYlcI=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=lZALG5sTXlMPqrsOLS/yaty2jriR/LTyg3IdEkV8qdFkn4YJsyZPlWwfF0XkAqown
 3BuqkKcgoaRM8yFRhzGBYmukCsSNovqcKKm3Ctw4txJpl7hhyvL1ZjXInR40k254q1
 4K+LX6Un3wdbHsq1NRjZUakrIvF5dJwVngztyjcetUsoSlAbkC9Sis9dDAGkngYMPF
 0VkLqgYxFGQYCCxiRVpQovc29HbEmnVWG/FMpk6PmFRQ2CMDLDlkJAVa5O8of+K+WD
 fV8gUItx7obJYR2SXH12dgk9enR2mry/4PvgNBX8BfX7bvlb1a14WcjNdvfaUzJLfY
 oSX81bSpC0wRw==
Subject: Re: [PATCH net] ixgbe: ptp: init timecounter before registering the
 clock
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 richardcochran@gmail.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Thu, 17 Dec 2026 09:32:26 +0000
Message-ID: <179749994630.3147.11476540256875660831@kernel.org>
In-Reply-To: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the PHC is re-created, ixgbe_ptp_create_clock() now
  programs the hardware from the previous session's timestamp config and…
- [Low] Stale comment: in ixgbe_ptp_create_clock() the early-return
  branch is still commented '/* do nothing if we already have a clock…
- [Low] If ptp_clock_register() fails, the PTP hardware may already be
  timestamping with nothing maintaining it.

--

ixgbe: ptp: init timecounter before registering the clock

This patch moves the ixgbe_ptp_reset() and INIT_WORK() calls ahead of
ptp_clock_register(), so adapter->hw_cc and adapter->hw_tc are set up
before /dev/ptpN becomes visible. ixgbe_ptp_create_clock() now calls
ixgbe_ptp_reset() on both the clock reuse path and the new clock path.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> index 6885d2343c483..43f2ced4031d0 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> @@ -1375,8 +1375,10 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
>  	long err;
>  
>  	/* do nothing if we already have a clock device */
> -	if (!IS_ERR_OR_NULL(adapter->ptp_clock))
> +	if (!IS_ERR_OR_NULL(adapter->ptp_clock)) {
> +		ixgbe_ptp_reset(adapter);
>  		return 0;
> +	}

[Severity: Low]
This isn't a bug, but the "do nothing if we already have a clock device"
comment above this branch no longer matches the code. The branch now does
a full ixgbe_ptp_reset().

The kernel-doc for ixgbe_ptp_create_clock() still describes only the setup
of the entry point table and the clock device.

The kernel-doc for ixgbe_ptp_init() still says:

  If PTP support has already been loaded it simply calls the
  cyclecounter init routine and exits.

That work now happens inside ixgbe_ptp_create_clock().

Should these comments be updated as well?

[ ... ]

> @@ -1436,6 +1438,8 @@ static long ixgbe_ptp_create_clock(struct ixgbe_adapter *adapter)
>  		return -EOPNOTSUPP;
>  	}
>  
> +	ixgbe_ptp_reset(adapter);
> +

[Severity: Medium]
Can this program the hardware from a stale timestamp config?

ixgbe_ptp_reset() starts with:

	ixgbe_ptp_set_timestamp_mode(adapter, &adapter->tstamp_config);

The defaults are only applied later in ixgbe_ptp_create_clock(), after
registration:

	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;

Consider this sequence:

  ndo_hwtstamp_set()            /* user enables RX/TX timestamping */
  ixgbe_close()
    ixgbe_ptp_stop()            /* ptp_clock = NULL, tstamp_config kept */
  ixgbe_open()
    ixgbe_ptp_init()
      ixgbe_ptp_create_clock()
        ixgbe_ptp_reset()
          ixgbe_ptp_set_timestamp_mode()  /* programs the old config */
        ptp_clock_register()
        tstamp_config set to HWTSTAMP_FILTER_NONE / HWTSTAMP_TX_OFF

ixgbe_ptp_set_timestamp_mode() writes ETQF, TSYNCTXCTL, TSYNCRXCTL and
RXMTRL from the old config. It also sets adapter->flags, including
IXGBE_FLAG_RX_HWTSTAMP_ENABLED, plus IXGBE_FLAG_RX_HWTSTAMP_IN_REGISTER on
82599/X540. Nothing reprograms the hardware after tstamp_config is reset.

After that, ixgbe_ptp_hwtstamp_get() reports timestamping as disabled.
However, ixgbe_process_skb_fields() still sees
IXGBE_FLAG_RX_HWTSTAMP_ENABLED and keeps timestamping RX packets.

On X550/E610 with HWTSTAMP_FILTER_ALL, that means every packet is
converted under tmreg_lock. TSYNCTXCTL also stays enabled, while the TX
path treats TX timestamping as off.

Before this patch, the config was reset first and then programmed by the
ixgbe_ptp_reset() call in ixgbe_ptp_init(). So each re-creation disabled
timestamping in hardware, which is what the "set default timestamp mode
to disabled here" comment describes. The same close/open path is also
reached from ixgbe_setup_tc().

Would it work to apply the defaults before this ixgbe_ptp_reset() call on
the create path? Another option is to split the timecounter init out of
ixgbe_ptp_reset().

>  	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
>  						&adapter->pdev->dev);
>  	if (IS_ERR(adapter->ptp_clock)) {

[Severity: Low]
What state is the hardware left in if ptp_clock_register() fails here?

By this point ixgbe_ptp_reset() has already programmed the PTP hardware
from tstamp_config. The error return skips the defaults. Then
ixgbe_ptp_init() returns before setting __IXGBE_PTP_RUNNING:

	if (ixgbe_ptp_create_clock(adapter))
		return;

Suppose tstamp_config still holds an enabled setting from an earlier
session, as in the close/open sequence above. Then RX timestamping stays
enabled in TSYNCRXCTL/ETQF, and IXGBE_FLAG_RX_HWTSTAMP_ENABLED stays set.

With __IXGBE_PTP_RUNNING clear, ixgbe_service_task() skips
ixgbe_ptp_overflow_check() and ixgbe_ptp_rx_hang(). ixgbe_reset() also
does not re-apply the PTP state.

RX timestamps would keep being converted through hw_tc with no overflow
tracking. On 82599/X540, a latched RXSTMPL/H for a dropped packet would
never be released, so RX timestamping would stop.

Before this patch, a registration failure returned before any PTP
hardware programming. Userspace could already reach a similar state by
calling ndo_hwtstamp_set() after a failed registration, but this patch
adds an automatic path into it.

Applying the defaults before ixgbe_ptp_reset(), as suggested above, would
also cover this case.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082939.2497544-1-yuanfuxie%40stu.pku.edu.cn
