Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E9F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 11:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4LkfOK77;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=in88n8Yx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3929181E49;
	Sat, 12 Dec 2026 11:42:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mOcIR9e3lrhS; Sat, 12 Dec 2026 11:42:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C16F81E4B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797075760;
	b=plAvizJJn3ZHZezbgBG1yg5K7S4s3TAZGEIfT2V/CtSdcmDgQTL+C+8DSgTLkgbkj7/5
	 7EtRpwwI4+/RTQwKHGnvs5QoUROI95Y8tsPjOIkDxMNyBpMOFwFuYyoeV19ldrMLHYjbk
	 5ZjHp1kInXQzhLKs/x5cNXvSZJlW5blGhopo/V5PO0GNckHVHkYfkOHFs/2UnEInyWheA
	 0aMOYCy4jkkju/wSGFJ4AF29RSRcFNfwf/DrKw270cvGF9uAyRAhptMBnkwKjIutySmhU
	 VsBOH1jx8a7z6SX6pyAWch5fHNbOfRXoTXPSkx6Xw2Zo2wAeX4V5A5gguoXdGHyxDmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075760;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=E/uoxfqVJu+9zZZn5dtvbmv0vrsVyvRS+xI8keLDZ8s=;
	b=DxuWO28W62jYCASFZcgObAFRKIfbJRMx+H1SuKPRp580Bf7IuUw/qUaUcbpvXROdnyMb
	 E2zjoQ9sjwZfDOgJ3loq+5R/3HECnZaLOpm/KdXDBxNu0j+WwOROic3JITQesEn3mZvrL
	 w4e2+0ODmMSH6bJDtz6Q1A7Wd3L6xR6lz5nnNl0iUszPikiMNdgqnSyTqfOduV9W7n2+q
	 1WVa25HQ9bxk2NQX9XuuiubLp+oxJPhGbhwPMLI+x0ciSn+eVSXwr1QGjG0lzbARIcrAs
	 DLLV+ll63mBKn+XfNj3NtQr2EAKR18IN4djPtJrXmJDzOe4Sy/SU5nPUqulndHEab1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=in88n8Yx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797075760;
	bh=E/uoxfqVJu+9zZZn5dtvbmv0vrsVyvRS+xI8keLDZ8s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4LkfOK77JwJ3n+2DMgX4k6ZR4cHrgQW6/lAQo477MQzYdjRM4E8CG5XwMjq5QHkS6
	 vcUGWlSDTGR83VRrVOIN9v6+FsbHgfedQ23t8qkTAXB2gON8d22bzNYwT8XU66XA0W
	 WuzJVoUpNWqjUGRWWdZ8770duzg+JwOfU/jB3aBnfChazfvuHYHEncKnUJaaIrYwbO
	 RTOi7bFo/khrNt4bCxh2XJvZGOnB02iLkcUAzvuXn5gYTPAWAZdIaJDC53sFWWn4kR
	 7joM14QUwFTwSGpw1La4MCQF8rAO4pJvo7zxaOPhgeFJYNIbW53fpIhlG9APtaFpaf
	 sdjxcad8tDOgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C16F81E4B;
	Sat, 12 Dec 2026 11:42:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A49E36A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 11:42:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 47A0C81E4B
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 11:42:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tskDF72zvvPK for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 11:42:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D6AD681E49
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=in88n8Yx
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D6AD681E49
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 11:42:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0959FC0A296
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 11:42:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 905E960439;
 Sat, 12 Dec 2026 11:42:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5777B11ED0055; Sat, 12 Dec 2026 12:42:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797075753; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=E/uoxfqVJu+9zZZn5dtvbmv0vrsVyvRS+xI8keLDZ8s=;
 b=in88n8Yx1fgRH4dJIwm0bO2ovXoLvFcctKNzIm2GD3bNdMyzf0eK9iSP7VmH90lqXLU1fB
 KuJgtvjoaSTFu24xBVFHaf/Dw2DjQrPhAvmnwN36V+z8++SvJ6DmxIu4N/TWi0YGzj2YVV
 jrM/yQY/bfX9LxyXihIe2diFOTHRv00mY0hnrSO3InZgGP1Jj1z5lpa1RijoLtsSUyp3rC
 uKGQ1bv6pE3z090l4yX1sYuUAk/MWPQwFLtdHIuEp/c9c2omHVT9yTs46AeXd+e6Px0KrO
 cRtXeKOBul8uOJRXDYDUHV2bdGuI2ZT7lp+XjcJzAYNmB5f/CXt5QDdg46bJrw==
Message-ID: <b76cc85e-60aa-486b-85b4-0fbde6cff91a@bootlin.com>
Date: Sat, 12 Dec 2026 12:42:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2 2/2] igb: report the requested pause settings
 when pause autoneg is on
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
References: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
 <20261211081844.185011-3-maxime.chevallier@bootlin.com>
 <sashiko-outbox-265205@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-265205@kernel.org>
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

Hi,

On 12/12/26 09:19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] igb: igb_get_pauseparam() misreports unresolved
>   e1000_fc_default on SerDes
> --
> 
> commit 6ec1feefadc4c2e1afc86192ecfa60ddfc8adb43
> Author: Maxime Chevallier <maxime.chevallier@bootlin.com>
> 
> igb: report the requested pause settings when pause autoneg is on
> 
> This commit changes igb_get_pauseparam() to report hw->fc.requested_mode
> instead of hw->fc.current_mode when flow control autonegotiation is enabled.
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
>> index b1d991f1d1020..8f8c5354919c4 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
>> @@ -377,15 +377,21 @@ static void igb_get_pauseparam(struct net_device *netdev,
>>  {
>>  	struct igb_adapter *adapter = netdev_priv(netdev);
>>  	struct e1000_hw *hw = &adapter->hw;
>> +	enum e1000_fc_mode mode;
>>  
>>  	pause->autoneg =
>>  		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
>>  
>> -	if (hw->fc.current_mode == e1000_fc_rx_pause)
>> +	if (adapter->fc_autoneg)
>> +		mode = hw->fc.requested_mode;
>> +	else
>> +		mode = hw->fc.current_mode;
>> +
>> +	if (mode == e1000_fc_rx_pause)
>>  		pause->rx_pause = 1;
>> -	else if (hw->fc.current_mode == e1000_fc_tx_pause)
>> +	else if (mode == e1000_fc_tx_pause)
>>  		pause->tx_pause = 1;
>> -	else if (hw->fc.current_mode == e1000_fc_full) {
>> +	else if (mode == e1000_fc_full) {
>>  		pause->rx_pause = 1;
>>  		pause->tx_pause = 1;
>>  	}
> 
> [Severity: Medium]
> Can this misreport pause settings when hw->fc.requested_mode is still
> e1000_fc_default?
> 
> igb_probe() sets hw->fc.requested_mode to e1000_fc_default, and an early
> return on igb_check_reset_block(hw) in igb_setup_link() leaves it there.
> On internal SerDes adapters, igb_config_fc_after_link_up() still updates
> hw->fc.current_mode from autonegotiation and applies it to the hardware.
> 
> Because none of the mode checks match e1000_fc_default, igb_get_pauseparam()
> then reports rx_pause = 0 and tx_pause = 0 while pause is active.  A later
> ethnl_set_pause() call to disable pause (rx off tx off with autoneg on) then
> sees no change and skips igb_set_pauseparam().
> 
> Falling back to hw->fc.current_mode when hw->fc.requested_mode is
> e1000_fc_default would avoid this regression.

The problem seems real, but I am not sure this is the correct solution though.

Sahiko says :

> igb_probe() sets hw->fc.requested_mode to e1000_fc_default, and an early
> return on igb_check_reset_block(hw) in igb_setup_link() leaves it there.
  
Isn't this the actual problem ? I'm not familiar enough with these Intel chips
and drivers, but couldn't we read the FC values from EEPROM even when the PHY
reset is blocked ?

It would be cleaner than doing a :

  if (adapter->fc_autoneg && hw->fc.requested_mode != e1000_fc_default)

I'll send a V3 with what I _think_ is better, let's see how this goes.

Maxime
