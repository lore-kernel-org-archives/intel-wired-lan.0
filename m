Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C992606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 16:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=X5XAn4AW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oZJV+Wp/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4AE080DE6;
	Thu, 24 Dec 2026 16:58:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gRGMVL3zTBGX; Thu, 24 Dec 2026 16:58:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DE43280DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798131516;
	b=GLuDbWZUGXkDqbaJuhuJCJAfa1LM9+/HnDWaTPLA38/VSYOSnEWVUETN8hcecLUBeK4v
	 a/RMrrFy/u4EUukLY50cvzW0gDbFU0b6uXEF+qNFbEjDkaKB5e6XNFtGlOwh/dFNCay+y
	 qMV4vt99FrRT+UrhnTcqpcWXUeXDxMeZzpXb3la0g+vq9Dcs35zf40oGUUgRkAT4zYKL9
	 P+5xT6TDo+S/jQ52RaFiZZWSw+yLVeUaEplmnLf+mNCDZPMDaeI+Tx+wTCWdlMNByFTaF
	 1qXusKEpmsUjNNgEqRG5DJKvPwOqPUCNKDy7ek69M34OP8MJe+GgqssPUWEAxVKvArA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798131516;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GVuntMRJC58Vxs/mQmWojtWUj6kIo322PrV8WAEydYs=;
	b=OQANTlkp75ruJzq0EDfjc7qc4IhkDi07MyNXPSXygECRADwlnPsV6E/44dQE6QjcJptQ
	 0VEt289mEqMTw/+TMmO8mjlPhyddsIva1tHJr1jQYumFwxwnC5DtL5MImLgLodLoHCO+u
	 0ZYWNBQ/W+XcfadoqUEUacN5CSpLPu5ki/McI15CshGRgvIRDxoRUgIPHX22l+oparfxm
	 i3e75yS1xcF0rxx9060NYMmXQXf53QLGFbsqvV7fYvY667lhl6I1WrnyxlykX3Y+1YPuA
	 p5+f+3OoFtpVjdZ5vwKf/78WGRiZkuzCdivRrqRNFfA11yGW4FsHyiKAtUPqKXqjMUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798131515;
	bh=GVuntMRJC58Vxs/mQmWojtWUj6kIo322PrV8WAEydYs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X5XAn4AWNrflAoptHGgMVQcUbEcDpGd6jg57taNtEcw1W4CDVs1Y4IRjFiH1UW8CA
	 K9NXrvjfVnesOj90t8KA98S6h/I6d8njt9yEPpcL17K/pzzLlsxpemhsp+vl5Qajv8
	 r6KdSTkZhFtyJ20RSr9hCvtjduf4eWFFS3zqpDtjXsvtJlsC4ADLp0IaYC15eIN9CD
	 qO8nGWKeaTEPp1Dk6Zfk/JCTKT2/nopag0gbMnapjCsEWL/uW5VTZ9o8v+NPbzF21j
	 WG/uJSi5zKP1oq+If8/1sUDuQnBf+iYtbk/rzVGiCZ61UJSAwdFOl725S6WsvOaGcx
	 E9WOubu3BlPRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE43280DE7;
	Thu, 24 Dec 2026 16:58:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D647575
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 16:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C816760608
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 16:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N7cmBzYDlnNy for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 16:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A43D9605E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::11"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::11; helo=out-17.mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=oZJV+Wp/
Received: from out-17.mta1.migadu.com (out-17.mta1.migadu.com
 [IPv6:2001:41d0:203:375::11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A43D9605E0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 16:58:29 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=CElqhLzb+d023J1kDJkmFXdPalP2wKXKkTzf0gk6SKI=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798131506; v=1; x=1798736306;
 b=oZJV+Wp/3FkjkO5qcynnnyQR6Qqt56mnlgRreApzea25QVL7LcQDW6Wzo7CWJZZ7466sg1jB
 7GuA533ET9q26HHo1cCxagiJkPs7cV92WVn6IsK4rYeGPcY48vjhrQYy3axHTqtuorhmKhA5GWc
 ldPmxLdTWE65dAibCmwUvW2g=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 653a7147beb5579b;
 Thu, 24 Dec 2026 16:58:26 +0000
X-Mizu-Trace-ID: 653a7147beb5579b
X-Migadu-Flow: FLOW_OUT
Message-ID: <862e0876-0451-49d7-9b44-ba1127d5608b@linux.dev>
Date: Thu, 24 Dec 2026 16:58:24 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/3] igc: restore PTP frequency adjustment after
 reset
To: Chwee-Lin Choong <chwee.lin.choong@intel.com>,
 intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
 <20261224131856.2169324-2-chwee.lin.choong@intel.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261224131856.2169324-2-chwee.lin.choong@intel.com>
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
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/12/2026 13:18, Chwee-Lin Choong wrote:
> igc_reset() calls reset_hw(), which clears the 1588 timer registers.
> igc_ptp_reset() then restores the PHC time, but not TIMINCA.
> 
> TIMINCA holds the frequency correction set by igc_ptp_adjfine_i225().
> Its value after reset is 0, which means no correction: the PHC keeps
> running, but at the raw oscillator rate. It drifts until the PTP servo
> corrects it again, so every reset causes a frequency jump. This happens
> on interface down/up and on link setting changes with "ethtool -s".
> 
> Save the value in adjfine and write it back to TIMINCA in
> igc_ptp_reset(). The driver can keep its own copy because only software
> sets TIMINCA. Take tmreg_lock in adjfine so it cannot race with the
> restore.
> 
> At probe, adjfine has not been called yet, so ptp_timinca is 0.
> igc_ptp_reset() then writes 0 to TIMINCA. This is the same value the
> register has after reset, so the PHC behaves as before this patch.
> 
> Tested on I226-LM with phc_ctl from linuxptp v4.4: set the frequency to
> +100 ppm, then reset 5 times with "ethtool -s" and 5 times with
> interface down/up. Without this patch, the PHC drift against
> CLOCK_REALTIME changed by 99.9 ppm after every reset, so the whole
> adjustment was lost. With it, the drift changed by less than 0.1 ppm.
> 
> Fixes: 5f2958052c58 ("igc: Add basic skeleton for PTP")
> Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
> ---
>   drivers/net/ethernet/intel/igc/igc.h     | 1 +
>   drivers/net/ethernet/intel/igc/igc_ptp.c | 6 ++++++
>   2 files changed, 7 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
> index 17f213cc93e4..e427047df771 100644
> --- a/drivers/net/ethernet/intel/igc/igc.h
> +++ b/drivers/net/ethernet/intel/igc/igc.h
> @@ -327,6 +327,7 @@ struct igc_adapter {
>   	struct timecounter tc;
>   	struct timespec64 prev_ptp_time; /* Pre-reset PTP clock */
>   	ktime_t ptp_reset_start; /* Reset time in clock mono */
> +	u32 ptp_timinca; /* Last TIMINCA set by adjfine, restored on reset */
>   	struct system_time_snapshot snapshot;
>   	clockid_t snapshot_clock_id;
>   	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
> diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
> index b40aba9ab685..986295323fb5 100644
> --- a/drivers/net/ethernet/intel/igc/igc_ptp.c
> +++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
> @@ -49,6 +49,7 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
>   	struct igc_adapter *igc = container_of(ptp, struct igc_adapter,
>   					       ptp_caps);
>   	struct igc_hw *hw = &igc->hw;
> +	unsigned long flags;
>   	int neg_adj = 0;
>   	u64 rate;
>   	u32 inca;
> @@ -65,7 +66,10 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
>   	if (neg_adj)
>   		inca |= ISGN;
>   
> +	spin_lock_irqsave(&igc->tmreg_lock, flags);
> +	igc->ptp_timinca = inca;
>   	wr32(IGC_TIMINCA, inca);
> +	spin_unlock_irqrestore(&igc->tmreg_lock, flags);

scaled_ppm is stored as adapter::ptp_clock::dialed_frequency. why do you
need another storage, and locking just to recover the value?

>   
>   	return 0;
>   }
> @@ -1329,6 +1333,8 @@ void igc_ptp_reset(struct igc_adapter *adapter)
>   
>   	switch (adapter->hw.mac.type) {
>   	case igc_i225:
> +		wr32(IGC_TIMINCA, adapter->ptp_timinca);
> +
>   		timadj = rd32(IGC_TIMADJ);
>   		timadj |= IGC_TIMADJ_ADJUST_METH;
>   		wr32(IGC_TIMADJ, timadj);

