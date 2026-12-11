Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B4E606A33B
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 09:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ezQepUwe;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+NxOzrT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D61D80E0A;
	Fri, 11 Dec 2026 09:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WQO0XUZQvtEt; Fri, 11 Dec 2026 09:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7039580D7C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983092;
	b=Vs9fGiZo2C6xNJZQNV/m5MVYy/6lJ/JkWOqdRPArj98PcpvxXUnEwwBWKpTbT09B+eRo
	 yfcLXtHadPLHBZeJGIsUkfZB9fk/bNJLA/CuBlS0zIcI6OcV1hFGqPw8Y6S/mw7OQjFns
	 eEPNW+TdehVG77Qlupx2wlNhHhmV3tnTc0Mp8QC/seY+weRn44mQJGpo6Ni6SoTx+jKCE
	 BTrTC154LaZ9u1dEm05iB22IkX7GrI8wX4uWDUbDTM20BGiyPNVcaZlH8bd2o90FD3aSE
	 zveUglwb+b+gaaJ1z9tpY21SoNX9hzaPkVrI19xqt4vmsIirAHvuUGeU+bm0VrtPlcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BI4Tzec+aFY9fB9TbeohkfdijfEmm8/6LCyePkJ1kcc=;
	b=H0KegtTmUZfrbAr9jvvXivKTqIzbUZCneFKB9xM3p+YXndvCOaq01fYtkIgq5GCtz3Ia
	 3p7PSGCK2l0WFm6IT21saYU1Tbr9Z0rPS7oan28tjhjxQWtBf6iJ252JRd71U1hfSNsG8
	 vNyjqTjRz/xkvZ1PjwkbreeMdduU7WgZdpVqxw1Q2stzttU8UUDcdyM1uwq742+3UxmHb
	 vVMPa3ae7Y5grgRRGf9i9fgkSnFk0JZVHuCU3w/blIqZOqgugkaD5ntCXkQYk4WcDbyUe
	 y9R8ow8J166NHr0eSHg4qvOcJTEXixz+xqUUGDsdBJmzomA9OfF1Uow4aya44Efmzxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796983092;
	bh=BI4Tzec+aFY9fB9TbeohkfdijfEmm8/6LCyePkJ1kcc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ezQepUwecB3Y87Mw6cC9ZaljeqWYc3WG8qUnqOJjDNPWL4Rzo2/rM42rDk7+Tmduj
	 35gO3cbPjw6bspgkUF6MR2bS/8m7Hk8kUU+4CaXBNncOuhHAs19SY2PWQlTd8cAMze
	 XkN07g2HyiF5e+77HfV8hb2RszVnrt4kHwsjh6bOunyIODDWRbfJlcxTbWmU/RU6HL
	 rtOJXxdAOETt4NX4VDBPqPZcTBfVya3goU0fI6tmlsMUVknaq/G0rx2Oqc7Gqz99zo
	 NFnlmmvx9K4glo2s0elSnufev6QRsvYmuLc6wCemLbMf4iaYOTb3vAILQZtPfmqWND
	 yhD1+PLsFy9mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7039580D7C;
	Fri, 11 Dec 2026 09:58:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 80C5B2FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:58:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 72C19605F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GRknYcACS9at for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 09:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6769D605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::4f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::4f; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=I+NxOzrT
Received: from mta0.migadu.com (out-79.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::4f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6769D605E6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:58:04 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=tAHe2Ef93SFYZsan3SUK8V349sfPoH7Vg9T+3lXN+So=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796983082; v=1; x=1797587882;
 b=I+NxOzrT0sneU7A8LG4Uz668gU2YOJc8LYmeifMpo0W6tehKW7GGie7LYe3MOHy2ue8q2Zd0
 cN9DgsVKTJjKYhWTmVhxNb+Rp+9C4oSMoO5JA3ItZoQlvzdnYJIvGv49uHkb5YSEIHB4p4FrxHd
 52zD3HaHBjF18WvOzip6Q1Ag=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 80f4d76dcbc15323;
 Fri, 11 Dec 2026 09:58:02 +0000
X-Mizu-Trace-ID: 80f4d76dcbc15323
X-Migadu-Flow: FLOW_OUT
Message-ID: <53d8126c-5609-4e77-9162-ed13ca81f9df@linux.dev>
Date: Fri, 11 Dec 2026 09:58:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] igb: initialize PTP before publishing the clock device
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Richard Cochran <richardcochran@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261211092035.561022-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 09:20, Yuanfu Xie wrote:
> igb_probe() registers the netdev before igb_ptp_init() runs, and
> igb_ptp_init() registers the PTP clock before initializing tmreg_lock,
> ptp_tx_work and the timecounter.  The PTP character device is created
> inside ptp_clock_register() (posix_clock_register() ->
> cdev_device_add()), so /dev/ptpN is openable before the function
> returns.
> 
> Userspace can reach the callbacks while the state behind them is still
> zero: a PTP_SYS_OFFSET ioctl on /dev/ptpN goes to
> igb_ptp_gettimex_82576(), which takes tmreg_lock and calls
> timecounter_cyc2time(), and a transmitting socket with hardware
> timestamping goes to igb_xmit_frame_ring() and calls schedule_work()
> on ptp_tx_work.  On a lockdep build the first is reported as
> "trying to register non-static key" for tmreg_lock, followed by a
> KASAN null-ptr-deref in igb_ptp_gettimex_82576 when the uninitialized
> timecounter is used (tc->cc is NULL).
> 
> Move igb_ptp_init() before register_netdev(), and perform all of the
> PTP setup - lock, work items, timestamping config and
> igb_ptp_reset() - before ptp_clock_register().  igb_ptp_reset() then
> runs before the clock is registered, so cancel the overflow work if
> registration fails, preserving the intent of commit b888c510f7b3
> ("igb: Avoid starting unnecessary workqueues").  Stop the PTP
> clock when register_netdev() fails.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> The crash seen when a PTP clock read is issued during the window:
> 
>   BUG: KASAN: null-ptr-deref in igb_ptp_gettimex_82576+0xe0/0x200 [igb]
>   Read of size 8 at addr 0000000000000008 by task trigger_ptp/618
>   Call Trace:
>    <TASK>
>    igb_ptp_gettimex_82576+0xe0/0x200 [igb]
>    ptp_ioctl+0x18d/0xef0
>    posix_clock_ioctl+0x82/0xd0
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>    </TASK>
> 
> Fixes: b888c510f7b3 ("igb: Avoid starting unnecessary workqueues")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/net/ethernet/intel/igb/igb_main.c |  7 +++---
>   drivers/net/ethernet/intel/igb/igb_ptp.c  | 26 ++++++++++++-----------
>   2 files changed, 18 insertions(+), 15 deletions(-)
> 
> Tested on v7.3 (c03c1a14507d) with KASAN and lockdep, using QEMU's
> e1000_82576 device model and the unmodified driver built from that tree.
> A kprobe widened the ptp_clock_register() return by one second while a
> PTP_SYS_OFFSET ioctl was issued on the appearing /dev/ptpN from the other
> CPU.  Before the patch, 3/3 runs hit "trying to register non-static key"
> followed by a KASAN null-ptr-deref in igb_ptp_gettimex_82576; with the
> patch, the same ioctl returned 0 and no splat was reported (1/1).
> The patch applies to v7.4-rc6 (292ac9b693fa) and checkpatch --strict is
> clean; W=1 and default builds add no new warnings.
> 
> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba1..4302aeb38380 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -3535,6 +3535,9 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	 */
>   	igb_get_hw_control(adapter);
>   
> +	/* do hw tstamp init after resetting */
> +	igb_ptp_init(adapter);
> +
>   	strcpy(netdev->name, "eth%d");
>   	err = register_netdev(netdev);
>   	if (err)
> @@ -3582,9 +3585,6 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	if (hw->dev_spec._82575.mas_capable)
>   		igb_init_mas(adapter);
>   
> -	/* do hw tstamp init after resetting */
> -	igb_ptp_init(adapter);
> -
>   	dev_info(&pdev->dev, "Intel(R) Gigabit Ethernet Network Connection\n");
>   	/* print bus type/speed/width info, not applicable to i354 */
>   	if (hw->mac.type != e1000_i354) {
> @@ -3656,6 +3656,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>   	return 0;
>   
>   err_register:
> +	igb_ptp_stop(adapter);
>   	igb_release_hw_control(adapter);
>   	memset(&adapter->i2c_adap, 0, sizeof(adapter->i2c_adap));
>   err_eeprom:
> diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
> index 638d8242b66b..85b0df5b71d6 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ptp.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
> @@ -1378,27 +1378,29 @@ void igb_ptp_init(struct igb_adapter *adapter)
>   		return;
>   	}
>   
> +	spin_lock_init(&adapter->tmreg_lock);
> +	INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
> +
> +	if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +		INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
> +				  igb_ptp_overflow_check);
> +
> +	adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
> +	adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
> +
> +	igb_ptp_reset(adapter);
> +
>   	adapter->ptp_clock = ptp_clock_register(&adapter->ptp_caps,
>   						&adapter->pdev->dev);
>   	if (IS_ERR(adapter->ptp_clock)) {
>   		adapter->ptp_clock = NULL;
>   		dev_err(&adapter->pdev->dev, "ptp_clock_register failed\n");
> +		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> +			cancel_delayed_work_sync(&adapter->ptp_overflow_work);
>   	} else if (adapter->ptp_clock) {
>   		dev_info(&adapter->pdev->dev, "added PHC on %s\n",
>   			 adapter->netdev->name);
>   		adapter->ptp_flags |= IGB_PTP_ENABLED;
> -
> -		spin_lock_init(&adapter->tmreg_lock);
> -		INIT_WORK(&adapter->ptp_tx_work, igb_ptp_tx_work);
> -
> -		if (adapter->ptp_flags & IGB_PTP_OVERFLOW_CHECK)
> -			INIT_DELAYED_WORK(&adapter->ptp_overflow_work,
> -					  igb_ptp_overflow_check);
> -
> -		adapter->tstamp_config.rx_filter = HWTSTAMP_FILTER_NONE;
> -		adapter->tstamp_config.tx_type = HWTSTAMP_TX_OFF;
> -
> -		igb_ptp_reset(adapter);
>   	}
>   }
>   

Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
