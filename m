Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C49606A339
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3hQOiSvB;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L58+3im0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E91280DEE;
	Tue,  8 Dec 2026 13:49:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IASVreI67ROO; Tue,  8 Dec 2026 13:49:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DECFE80DF5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796737752;
	b=G2YnJexRI6KdWfz3S78T6ClXudzFxgW5jCd+ExLbWQgQAH050759vcvp3Aovblgk5U9c
	 oKquxO6kKsZOIH3mSAklQB+emrM3HbjbC4pzM4gL9ky+xxRlpQQGxXeBCcafFZ+392P2o
	 bSe+BcYAbLcmIZYhQRmXvdu0OQ128F8CPHLn1dmH6J1LT2fZfldmEKBRUsFmEIB1gcH92
	 YBS8JbaOkTHujqBvlvqwqpMxWvfMakOg4sJ7/mAqkgh3hQYJ4/b5bT9y/5XcSlh++ALEy
	 jpJ7fg0kMFNKbqel6VCxFajvD9X17B9akYcV52rw9PePnZQnq3M+PlYQlRK8brPWUUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796737752;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ah9wcd7Yh7qkgmR2HUxPQPLMYnC6ueWMiGSMWIB1bWM=;
	b=Dck3RNqJn6zTTIrTJJnlXoufju2brHeMzDa7W/uN+RPau3rsMfknQWNHogP04DwaCwdY
	 lZaiadpAC/kKeLIOpABdsSpTJti8RYswHrFE3X63OXlGpoxuDU+kSqiJegUhKo5iwg3GP
	 nby6RtN7ADwhEggaMqVLYqKSLhJvcEkYv8+S7tfAYHfRKicSnTMKOexYEP50XuzcbEcub
	 7lnLuachi7rz8Iaupnekk33wiYNHZ6mlKrHqDoM2jemSKz3FprbAypARddxbtLoFaiQJp
	 xFh9wcuEQIlBjnco5KlKf43dBNAZymjjQMdxObKx5AIyFsJgz+t72zd171KNFXLsRXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L58+3im0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796737751;
	bh=Ah9wcd7Yh7qkgmR2HUxPQPLMYnC6ueWMiGSMWIB1bWM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3hQOiSvBvpksK8SegxGAepfCiXQWH2E7r23yHdVqxXRu14MX5wjAKKE/0ieQSRHB+
	 DKOV6Nd9tbCSe17sjfwkOH4cFufLlM8pov2efFvG/hDEHnF1Uc9c0IeffCFMC3ioe5
	 waadV4yXonhi8U9AudNWpVLhzV8I7HZs9hmgnraq4Ngq8EZGKQTutcxhDOZ8Cx6PNW
	 h+ZZNCkMcrscVm231JtWi+D3ljSoBurp0ena0W0yXOgmMkyYA0vS6oLv0JP/22dcz7
	 NEasNZZcavgSmVQJEshy4rat1qoD38D8x1uryKRxqlD2yj5UAhJ3RCGaOeMMPMkPh2
	 xRB8Dg9n6ORjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DECFE80DF5;
	Tue,  8 Dec 2026 13:49:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7DE2317
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 13:49:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC78D80DEA
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 13:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ue70Lw_C9tMm for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 13:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27AA080DEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=L58+3im0
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 27AA080DEE
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 13:49:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 79BB71A18C7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 13:49:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 480E060259;
 Tue,  8 Dec 2026 13:49:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C779F11EA13A7; Tue, 08 Dec 2026 14:49:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796737744; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=Ah9wcd7Yh7qkgmR2HUxPQPLMYnC6ueWMiGSMWIB1bWM=;
 b=L58+3im0/LnSN5s2K578hpbGDJLurGc2uMRs+xjThR8CYe1g76UnpMuzf5VD2gyQubLLX9
 rwzn2ncCsBXAD0kRNyu39zZyOW4J7M7isR72M5FAjM61OM57Y1uuMRFhddnsI/qHph6TyH
 Z9z8dW4zRppxaM9AkbWc2aq7EqXunr5+1Bc2Ni45kmeJN7ggajw1yrPeOSQLs3djRU9Vbe
 gh0V6HplvIq4P3VHLQenKS5qkDml/GLkUWeeLPz68c0Rnbt6QHJWt1M4NbQoMRb7YzuxPC
 iLKIMt5LmlNivyhW4QHno4kAwxYZ5bfnQ4xTg7TKfiF3iVrVxjK37iGJRZDspA==
Message-ID: <959c3476-a924-4d74-beae-caf7e3028e7f@bootlin.com>
Date: Tue, 8 Dec 2026 14:49:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next] igb: report the EEE LPI counters in the ethtool
 statistics
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-253959@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <sashiko-outbox-253959@kernel.org>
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



On 12/7/26 12:58, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] igb: igb_update_stats() reads MAC EEE LPI counters on
>   unsupported e1000_i354
> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>   igb_clear_hw_cntrs_82575()
> --
> 
> commit 13890fc938cd854d7091481d8845c86ea588e985
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the EEE LPI counters in the ethtool statistics
> 
> This commit adds register definitions for the EEE Tx and Rx LPI counters
> (E1000_TLPIC and E1000_RLPIC), reads them in igb_update_stats() on i350
> and newer MACs, and exposes them via ethtool statistics.
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>> index 554652ea33bd7..e153b65e94c64 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -6943,6 +6943,11 @@ void igb_update_stats(struct igb_adapter *adapter)
>>  		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>  		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>  	}
>> +
>> +	if (hw->mac.type >= e1000_i350) {
> 
> [Severity: Medium]
> Should this condition exclude e1000_i354?
> 
> In enum e1000_mac_type, e1000_i354 comes right after e1000_i350, so
> hw->mac.type >= e1000_i350 matches it as well.  Unlike i350, i210, and
> i211, i354 does not implement the MAC EEE register block and instead
> handles EEE in the external PHY (as in igb_get_eee() and igb_reset()).

I'm curious to know how sashiko knows these registers aren't implemented
on i354. I couldn't find a datasheet for it, so either it's been trained
on private material, or it's a hallucination.

Maybe Intel folks can shed some light here, are these registers there
on i354 ?

> 
> Reading E1000_TLPIC and E1000_RLPIC on e1000_i354 accesses unimplemented
> MMIO offsets on every stats update and can report invalid counts.
> Matching only e1000_i350, e1000_i210, and e1000_i211 on copper media
> would align this with the rest of the driver's MAC EEE paths.
> 
>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>> +	}
> 
> [Severity: Medium]
> Do E1000_TLPIC and E1000_RLPIC also need to be cleared in
> igb_clear_hw_cntrs_82575()?
> 
> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() after link setup to
> flush clear-on-read statistics registers.  Without clearing them there,
> stale LPI counts from before probe or across a reset remain latched in
> hardware and pollute adapter->stats on the first igb_update_stats() call.

Good point, I'll add the clearing

pw-bot: cr

Maxime
