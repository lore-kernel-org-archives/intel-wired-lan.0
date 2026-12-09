Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C34606A336
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iscFncaN;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JmUmj+ci
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9088B4052D;
	Wed,  9 Dec 2026 15:46:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7tYcBC0gNRNV; Wed,  9 Dec 2026 15:46:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6678A4050A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796831172;
	b=VoVCIEYt9AETUt9FAZZxhhVX/by4VTjeCjwrW9zGkhDIG/DOhHP+ChzFvZFsuRdOyUPV
	 9X/fNG+XRmLD2yWxRZbURXTWCjspyWa82rq7w91LikVPNk7iP1FoCsDbleD60HV24Veez
	 Tpj4bnLXYFoUwiFtqQ/2oANNwTQt6wjLV5YmuV22hzHlIBhJNZD9OieiMDrmQdZ5h11Ij
	 kXD2vj1o3u7ZeUqp1VQGHvXY8kd75A3eD1P2CsByVUt4Z0/EVQqRtiMZeMkSoeFEw+kRe
	 fmuIATguGQypMNjbem1tyoM4kRek7+HPKkxpTTMm0RWEt9cekztDGvmENqX8MrOu8TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4g+7Z1PR6ucb0eiER1FTqI3xi5PjJfZhoug7RMm5+aM=;
	b=YlNFkEPKJaoGUdNObLvt4lWlet+monxgsUojngvxrBgrH2W9kmFw9C31YwZWsYEyNAGX
	 V2DlnKxFQ1cxgsv4kOCeseR9NO4+/kQMAh55aiuB409yYzmfYPOrN1q9lRlATWrMy/6yL
	 2Jra0W2JskO8R5B2K2aDN+eZBM6tw50jxo7BPngjDMWVTaU19CRj8opTEvtiUMS+dxocF
	 95cLxqspO1ccj9Wfzd8ZwSx+xkLrGJDZIOmX5ZHohY+Z3GG4cHreC5Nv4mDVOWJMcl6ZY
	 iLt5cFwEi0EnQ0gLqXYz5p2OIfgA31L/sH/IdiEvymQvOwHd5blMhE+Mg0MVQqGSSsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796831172;
	bh=4g+7Z1PR6ucb0eiER1FTqI3xi5PjJfZhoug7RMm5+aM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iscFncaNc31/ZBma+RMesvkkhbZ5JnM1albPP0rkKG5Ve+a9GhuXeJj1g+C5moE0w
	 Le0JR4D+GWrg0RI4FUWir3AebeDqU+ldA8TPU1pgz0Se9KKbMVVOWaiQsZy6y6BLCW
	 cwKDRMPhrCBPfegzOjsYNegyaMfZTled/iYhucjSWyTPB0Kr/FD0ipuOT/xgDN72MC
	 6NrsqAcGd+LkXL9gJdPqsN5lpPrhz571QBz5x0iHurrgVFkENF0nvvgSzWTaB4uOhF
	 gsVQ6AfhbOv2QYjzXwcJZDq+GunOkeMebHI3Sw58dv2LPXmNtTlIJ9m273DGVvOSg3
	 jpQZWfz/PQO4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6678A4050A;
	Wed,  9 Dec 2026 15:46:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A32C2317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:46:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8934D6085A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:46:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e6zZuvUOTFiW for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:46:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 73FD1606CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=JmUmj+ci
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 73FD1606CF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:46:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F37031A19F2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:46:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C5A73601DE;
 Wed,  9 Dec 2026 15:46:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1443311ED1BE8; Wed, 09 Dec 2026 16:46:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796831161; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=4g+7Z1PR6ucb0eiER1FTqI3xi5PjJfZhoug7RMm5+aM=;
 b=JmUmj+ciahE9gXwIucuXbTylbykbT/4az86rSzZG3Gsr402FkAlFkABxrUuohhc6qZquFy
 rfrIpkXh/XzPmpUzgQtR6yrDiyXRHFatIIKkLXEjjZ0BMEYYb0qiy7Qr/pF8pZrBM3wyrl
 pfQ8HfIjCEiqRTjrkVmj9qgpSzWK5PdlepdnD4x7VO5ECuRv67hxc/EElqJW2cyzudOquK
 Gca9Cv90CeY9OEQzR+BFgvumGgLjbJ513gF/eIqRW9SXUF2ZCp0g6Ne/TFcTJ00dCVEaSO
 LVulxJSh5K1Wdcd4PhXBMtRmmbwDOZuP/hcxD5wEDmBaGnJA4jbi9+yTbmnIOw==
Message-ID: <9add4c0c-b6c3-496a-a8eb-67d310b2a401@bootlin.com>
Date: Wed, 9 Dec 2026 16:46:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 4/4] ixgbe: report the requested pause settings
 when pause autoneg is on
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
 <20261208154019.39592-5-maxime.chevallier@bootlin.com>
 <sashiko-outbox-259080@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-259080@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ixgbe: ixgbe_get_pauseparam() reports stale current_mode when
>   autoneg is off
> - [Low] ixgbe: commit message example inverts Pause and Asym_Pause
>   advertisements
> --
> 
> commit 00006abd7bea039822e1134a85073b966c075f1a
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> ixgbe: report the requested pause settings when pause autoneg is on
> 
> This commit updates ixgbe_get_pauseparam() to report hw->fc.requested_mode
> instead of hw->fc.current_mode when flow control autonegotiation is
> supported and enabled.
> 
>>  - locally, user asks pause RX on TX on, autoneg on
>>  - We advertise Pause + Asym
>>  - The peer advertises Asym
>>  - We resolve to "rx on tx off"
>>
>>  - User changes pause settings to RX on TX off
>>  -> this is what the HW already uses, we skip the reconfiguration, where
>>     we should actually have reconfigured as we need to update our
>>     advertisement to "Pause" only.
> 
> [Severity: Low]
> Are the Pause and Asym_Pause advertisements inverted in this example?

I made the same mistake on the igb patch, I'll update.

> 
> In ixgbe_setup_fc_generic() and ixgbe_get_link_ksettings(), ixgbe_fc_full
> (rx on, tx on) advertises Pause only, whereas ixgbe_fc_rx_pause (rx on,
> tx off) advertises Pause + Asym_Pause.  In ixgbe_negotiate_fc(), local
> Pause only against peer Asym_Pause resolves to ixgbe_fc_none.
> 
>> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
>> index 7d16b5be2f8ad..850a632dc2091 100644
>> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
>> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
>> @@ -556,18 +556,22 @@ static void ixgbe_get_pauseparam(struct net_device *netdev,
>>  {
>>  	struct ixgbe_adapter *adapter = ixgbe_from_netdev(netdev);
>>  	struct ixgbe_hw *hw = &adapter->hw;
>> +	enum ixgbe_fc_mode mode;
>>  
>>  	if (ixgbe_device_supports_autoneg_fc(hw) &&
>> -	    !hw->fc.disable_fc_autoneg)
>> +	    !hw->fc.disable_fc_autoneg) {
>>  		pause->autoneg = 1;
>> -	else
>> +		mode = hw->fc.requested_mode;
>> +	} else {
>>  		pause->autoneg = 0;
>> +		mode = hw->fc.current_mode;
>> +	}
> 
> [Severity: Medium]
> Can reading hw->fc.current_mode in the else branch still report stale pause
> settings and cause ethnl_set_pause() to skip reconfiguration?
> 
> ixgbe_set_pauseparam() only updates fc.disable_fc_autoneg and
> fc.requested_mode, leaving fc.current_mode unchanged.  Neither
> ixgbe_reinit_locked() nor ixgbe_reset() updates hw->fc.current_mode; it is
> only synced later by ixgbe_watchdog_update_link() once the link is up.
> 
> Disabling pause autoneg when requested_mode differs from the negotiated
> current_mode immediately reports the stale current_mode in ethtool -a and
> in the synchronous netlink notification.  A subsequent ethtool -A request
> matching that stale state is then skipped by ethnl_set_pause().
> 
> Reporting hw->fc.requested_mode whenever set_pauseparam is supported, or
> updating fc.current_mode synchronously when autoneg is disabled, would
> avoid this mismatch.

I need to tests this out on HW, as I'll respin let me see if I can make
sense out of this report.

Maxime

> 

