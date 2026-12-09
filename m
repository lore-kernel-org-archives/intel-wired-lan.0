Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D39606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 07:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=w5xs9k8a;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SafZBQY3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2341405A7;
	Wed,  9 Dec 2026 07:46:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UK7dLtFW3LHL; Wed,  9 Dec 2026 07:46:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 26100409A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796802378;
	b=sS9sq59/OZwECIaCV4Kq97cnp4YwjDAXXVxasULAcJx+sxAxuyRArmDtXrtbZvxE8ev7
	 D5CP930XSEJyqeYjKLRsBVhK2gh01FtwquuablBF3SuJt+fk/21OZV2DU2/Zk6d9rt4vW
	 tb1qMyCY5WZrIB4dmI+UyFYrxcklRKqBl9lMM6R1Lcv8Znr6l6Xa9RRN+NlQOW6OdPw0E
	 af5YR7+dKuYcxA8L/Dy9CKU68nf7iaSLRo5N/5kzGXXVKDjbjxyIAGm0kKBYdE9lBNvmx
	 SECjc+gQ5LMpTIBF4OhUJb0AGAPQIe7ES1f5t6MkpcZEfZ6iT7uii9+XDOiVL63KI9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796802378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jJeL1pyn+sK1V6Mfa4JtGtrRAZc7ecbnKRgL/D2QWbI=;
	b=hANQqtP/Gt9Pj0W4qLNCOUUJJ4HP7DPhqfSpQnJ3dgCQWyZgpLJ40CaaTDhD3hY3CND3
	 taUqwpQdpoKPOG5Zmk5w0GrC9Gqy0vW3fFz0Ea2ldoHPwH0JmbziAJQivxjCj0q/mN6PG
	 e0QWv1Is6gv9Uoj+OaAYEnZRwnnMNxzxPqvnKf+pd3nKIYvNYm07x1/TbKP9/MuMc1fF3
	 XV82HjV1+w3xeINLanLeADJWiJmbcX/l3xA5k7JREV3mb5mwpdiT5L5JqUljPvqbyqBZk
	 MzYcVJ0Uh8sNv07y/x0hUiMXWJ1NUyrFvX2dFUBsDXopo7WozUDHgM8FsygO5Xx6awg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SafZBQY3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796802378;
	bh=jJeL1pyn+sK1V6Mfa4JtGtrRAZc7ecbnKRgL/D2QWbI=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w5xs9k8aAlKc1nc3sIIL6bG3ioTzhctND5/HZ24hRaNgWtmhcl5rqhRSAr99EZO61
	 O7X1dHaeR8rTcCeJQ/WaFryUiWOE9KTHoAiNtCV3vVDxX/vfKM93+Q740pZPjLSkQr
	 8y6J34pTnI43Pj1xQOwx2FnGZ1CTmTG3hkyb7o9d8ZL7gjWg0W1Zu+yeoAWm5H54Sx
	 xpX5N8ZQhUU+S+tHD0BwTvU0WrXwZuMMGv2cBPqpbZyMzjA/reyC1wdSbrgPViYo4y
	 NIa24qBm/p9E8txpsxwMmxAWPKa58+fNsx1PsMb736Qjc3rR4imzG2gWM780n8Zyrs
	 VKFKc++0fHVAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 26100409A4;
	Wed,  9 Dec 2026 07:46:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E8C61BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 07:46:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60791409A4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 07:46:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6hMDvvU1RtZu for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 07:46:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 18748405A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=SafZBQY3
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 18748405A7
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 07:46:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id EC6EA4E41918;
 Wed,  9 Dec 2026 07:46:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C1F0E601DE;
 Wed,  9 Dec 2026 07:46:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8880C11ED0052; Wed, 09 Dec 2026 08:46:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796802370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=jJeL1pyn+sK1V6Mfa4JtGtrRAZc7ecbnKRgL/D2QWbI=;
 b=SafZBQY3zcO36AWc61FhFy2mmOxeB5BECz3/IGKvFECM2SKOwOJT9ELJMcYKL7Wujsbz+O
 7+itwxeRhM+AdzSjWOHw5CWM8TiyEbuoawE6Rgx/WwdzXs+ml41taKCpa5DO0cfALaBaVi
 4mSnh8+OnWV9LwQsCwkwmYQv7uPZT6VucSEEJLEgu5lA2hh//galLTjTOnz+6XZ+EGDjd2
 0Ej734veFrAvt7LlqDuW6xF2ur2uQvZ/By1wZT5GvHyTd33Xx40VrL9hMeuBNDb8w0b+Ih
 jaKjaO64QuGtjU7G1n5UqFtzA/QEsGUAnACS2/BShislOTu9zDO8hZ/FE+o8DA==
Message-ID: <de6982c4-bcbf-4389-869a-7082284c70ca@bootlin.com>
Date: Wed, 9 Dec 2026 08:46:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next] igb: report the EEE LPI counters in the ethtool
 statistics
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261206115832.85773-1-maxime.chevallier@bootlin.com>
 <sashiko-outbox-253959@kernel.org>
 <959c3476-a924-4d74-beae-caf7e3028e7f@bootlin.com>
Content-Language: en-US
In-Reply-To: <959c3476-a924-4d74-beae-caf7e3028e7f@bootlin.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 14:49, Maxime Chevallier wrote:
> 
> 
> On 12/7/26 12:58, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [Medium] igb: igb_update_stats() reads MAC EEE LPI counters on
>>   unsupported e1000_i354
>> - [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
>>   igb_clear_hw_cntrs_82575()
>> --
>>
>> commit 13890fc938cd854d7091481d8845c86ea588e985
>> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
>>
>> igb: report the EEE LPI counters in the ethtool statistics
>>
>> This commit adds register definitions for the EEE Tx and Rx LPI counters
>> (E1000_TLPIC and E1000_RLPIC), reads them in igb_update_stats() on i350
>> and newer MACs, and exposes them via ethtool statistics.
>>
>>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
>>> index 554652ea33bd7..e153b65e94c64 100644
>>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>>> @@ -6943,6 +6943,11 @@ void igb_update_stats(struct igb_adapter *adapter)
>>>  		adapter->stats.b2ospc += rd32(E1000_B2OSPC);
>>>  		adapter->stats.b2ogprc += rd32(E1000_B2OGPRC);
>>>  	}
>>> +
>>> +	if (hw->mac.type >= e1000_i350) {
>>
>> [Severity: Medium]
>> Should this condition exclude e1000_i354?
>>
>> In enum e1000_mac_type, e1000_i354 comes right after e1000_i350, so
>> hw->mac.type >= e1000_i350 matches it as well.  Unlike i350, i210, and
>> i211, i354 does not implement the MAC EEE register block and instead
>> handles EEE in the external PHY (as in igb_get_eee() and igb_reset()).
> 
> I'm curious to know how sashiko knows these registers aren't implemented
> on i354. I couldn't find a datasheet for it, so either it's been trained
> on private material, or it's a hallucination.
> 
> Maybe Intel folks can shed some light here, are these registers there
> on i354 ?
> 
>>
>> Reading E1000_TLPIC and E1000_RLPIC on e1000_i354 accesses unimplemented
>> MMIO offsets on every stats update and can report invalid counts.
>> Matching only e1000_i350, e1000_i210, and e1000_i211 on copper media
>> would align this with the rest of the driver's MAC EEE paths.
>>
>>> +		adapter->stats.tlpic += rd32(E1000_TLPIC);
>>> +		adapter->stats.rlpic += rd32(E1000_RLPIC);
>>> +	}
>>
>> [Severity: Medium]
>> Do E1000_TLPIC and E1000_RLPIC also need to be cleared in
>> igb_clear_hw_cntrs_82575()?
>>
>> igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() after link setup to
>> flush clear-on-read statistics registers.  Without clearing them there,
>> stale LPI counts from before probe or across a reset remain latched in
>> hardware and pollute adapter->stats on the first igb_update_stats() call.
> 
> Good point, I'll add the clearing

Looking again, only the base counters are actually cleared, not sure it makes
sense to add that to the clear list.

Anyway I'll respin with some version check added for i354,

Maxime

> 
> pw-bot: cr
> 
> Maxime

