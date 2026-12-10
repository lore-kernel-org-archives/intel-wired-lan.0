Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D748F606A339
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 08:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2P7Rx07j;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ysbBcSz+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B062C81F46;
	Thu, 10 Dec 2026 08:35:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGsyBM3W1ivQ; Thu, 10 Dec 2026 08:35:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 101FE81F47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796891731;
	b=edgMugSB8KcDKoc3c6qsR/hZMwZ3Oi37QIIatUslvSLzbbfu+kVX4F2E7Q/04iG2CTGF
	 5Bz6xJQOxD0k8dZqEqaQu7iEk5gCRdJ5twQiUTXZgEMc0ljBgjHBb0E13BOmlOdLt5XcI
	 Uzgzu1+HA+Hqp4IRzrsfKbE7+kE8XIIkiVEGAHcGZNIg1waV+hs3U5W9Yf+ohQvNpLWy1
	 AEUC6F2IvYTclJ3lh7bst5ZrneAPOdCWE5Zo2PtIXYMijlL37AvbPOjf7diP6eVvs2JjT
	 PZKi1/T0GX6vI+qkiYZ9tXVgjzDZAPBrqUP+urMYD8ZpwzFCgSuBWRY5b6ZwpBPA5OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796891731;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7Cep9E2q3Ofpm88LK1Cib1JsG9nbW2tyRw48qn48erg=;
	b=eVbc4fdSZFrLsKMQcfbCqzH1bywprQKQ3iaLecwHBmP+3B7ASIF+E5/DqxWhP4VjVWvq
	 2KYj0jbcBvzrAjyVc6IeGoT0KQ/AEQjknvXq7+HdpUe4JuwZ+googtPm50LVCk7HatE8E
	 OfWPK6zDpuRSGhzzmLFVR45E6+AVF1vi+QyZU9FnDvpnMlW1zZluYqead+0Ted/FxlYN1
	 BfzZPnYf0eUsyDIq2mcBhRosHM89+ouo9Yy+ZFVE84FIXwla7BrYRo+Rd4cgdYxMs9V1E
	 /WRvUjoe+7UhhqyHqkXAbRqXmbtHV6VxGcAYaIM41P0dchUdbyBlOS3PV/4eUKQuK3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ysbBcSz+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796891731;
	bh=7Cep9E2q3Ofpm88LK1Cib1JsG9nbW2tyRw48qn48erg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=2P7Rx07jROKvIz1DdFFfXxDXuOISylBRN30XTusXIVMEb8EJlXgNPPh2DsHOAtt78
	 J2E08iN0TLLp81zs8y/IBuNIGnRsfw2FG427HnW+6L/OJmSv6vdqORbGRgypqNS3VW
	 DPw03nmBaoEE8VXxvXJfps5UoU9JaKhL4p6JFuL/lZfJwmeagsh3JKjK7pEj7AmVGR
	 0gtbLy4cpMVsNIe8BOKe/xA1tjj+T1TnBMXyn924bYfyLdu12D0AkcfhE1kLEVxtFi
	 8wlquGBWpE02A6U9YjuSw0/1BIy/QayApYCpRDYYxcFQhzfajTgErVlmaXB9QKUNGG
	 Oge5Qwo1Y2yXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 101FE81F47;
	Thu, 10 Dec 2026 08:35:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B23B9372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:35:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9801D81F47
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:35:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id inw6COFzWdMd for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 08:35:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6815F81F46
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=ysbBcSz+
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6815F81F46
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:35:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 38F79C08CB7;
 Thu, 10 Dec 2026 08:35:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C4D4B604ED;
 Thu, 10 Dec 2026 08:35:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9B6E011ED1BE6; Thu, 10 Dec 2026 09:35:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796891722; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=7Cep9E2q3Ofpm88LK1Cib1JsG9nbW2tyRw48qn48erg=;
 b=ysbBcSz+9oXcPVi6FNiUfqnTXC8q2Kihls/ro3cDPHZueXfwYpljlfwWQvP9YcepcKYVgx
 5fmA6vLsnMJ9mrnRzhxAPfsVw/KROpfW9/f4bs/Z/7UVuv2gj5qCnPdN45Mx3F7BTnRcuS
 Mepw98vjKHz1a73xfwNgz/lXX/XomTz2pUL9JCPJwpyBsJ4w9Lw3Jh/h7PDnL3yZ3134OS
 1b9GMaxwJAg7eM8TFhQFMcMMN2wRDrcIpUtove2dbKgckbqduddE2V4Fp9JRF0rMKWkEHz
 yzLIlWcHltAX/BVo2t2bFiPnR+CW2im4CJXOYVaWLVWy9mKOGhyhXiVDRaq1UA==
Message-ID: <a7afba88-2c2b-4a83-b8cd-47c1a7ef06de@bootlin.com>
Date: Thu, 10 Dec 2026 09:35:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2] igb: report the EEE LPI counters in the
 ethtool statistics
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-260497@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <sashiko-outbox-260497@kernel.org>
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



On 12/10/26 09:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>   igb_clear_hw_cntrs_82575()
> --
> 
> commit 505a54dd1e0772009c8583f8d8cdb7a05a636ce8
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the EEE LPI counters in the ethtool statistics
> 
> This commit adds the clear-on-read EEE Tx and Rx LPI counter registers
> (E1000_TLPIC and E1000_RLPIC) for i350, i210, and i211 devices,
> accumulates them in igb_update_stats(), and exposes them via ethtool
> statistics as tx_lpi_count and rx_lpi_count.
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>> index 140013b96a833..32a5a532d5c2f 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -7076,6 +7076,17 @@ void igb_update_stats(struct igb_adapter *adapter)
>>  		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>  		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>  	}
>> +
>> +	switch (hw->mac.type) {
>> +	case e1000_i350:
>> +	case e1000_i210:
>> +	case e1000_i211:
>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>> +		break;
>> +	default:
>> +		break;
>> +	}
>>  }
> 
> [Severity: Medium]
> Should E1000_TLPIC and E1000_RLPIC also be cleared in
> igb_clear_hw_cntrs_82575() for e1000_i350, e1000_i210, and e1000_i211?
> 
> Because MAC software reset does not zero statistics registers,
> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() on probe, resume,
> and reset to flush all clear-on-read counters, including the
> device-specific registers through E1000_LENERRS and E1000_SCVPC.
> 
> Without clearing E1000_TLPIC and E1000_RLPIC there, stale LPI counts
> latched before probe (for example across a module reload or kexec) are
> folded into adapter->stats.tlpic and adapter->stats.rlpic on the first
> igb_update_stats() call, giving inaccurate ethtool LPI statistics.
> 
> Since igb_down() calls igb_update_stats() before igb_reset(), flushing
> both registers in igb_clear_hw_cntrs_82575() under the same MAC type
> check avoids losing active-link counts and matches
> igc_clear_hw_cntrs_base().

Yes this is on purpose. Other i350-specific counters aren't cleared,
if more needs clearing we should likely address that separately no ?

for these LPI counters, that would mean adding MAC type checks to know
which counters to clear or not...

I'll let the maintainers be the judge on that :)

Maxime
