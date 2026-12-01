Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B826606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 09:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WwdBIRdG;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b6kr1ut5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F206D608A9;
	Tue,  1 Dec 2026 09:42:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xx8DIVjAFDHK; Tue,  1 Dec 2026 09:42:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 44DA36081A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796118146;
	b=ew4iMf5GfAJ+IESp0YQ1sB0dAwSXK04fOUdVlLTiYujNs4phxR++MiHq7YJIzD+1afK5
	 3dAzRBan+/rLLLr2spBLiQirIpe4z4uqNOVJq0IpCkTtar8UZkxqqLWp6zsqNhIPs7kdT
	 ktXkGXDp5MzFXy8kQKdD9C4tBa68npx6s2LJBIPRMzEF0J1GC3646s1+cdFZpllvbsqCM
	 ONuA5mEPx+r+auF0IyLJnDqd9G731hpL6uKA56J1UBHIUr98b9Jt6Ab0fYhLfgfgPD5ah
	 J1tFbfIoaYKogsVaWN+yo03LkFI11NoXDEG90YvG8/mjilVHXo35uIfyDAkeW/1O7JQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796118146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
	b=nCh/fnEX6FvvRLe7nzIq/MH0WiDficjtoDRa4zCMsaQFmlR6C/2kUMS1fLuwmBpqc2O9
	 yjKr92F4rxaOsnouIoWjuDQPVHJt7x05bFGOCJJ4S0PUPTpnkI2TbC4sK+eyrpWvCR4v2
	 kQ9czNvSXw2aUQOCvbmCD7/Dx+PpnW7MnVxP8X+S3dgO6E5t4sgpXt5BZUHJhvX/XlU9c
	 uuW5EHGv/ywqrKkOlS4Dk7syLxCZ7L3NjskloFGUUnOX6Dx1dwBuF/VMClMVLJgoRl5aC
	 K/13s2Z38NmqWucZpWz+1SmD1SN3tYMh6AVVnWTpjonXv+HcQ2NG+i9vfErQBbO3DrQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796118146;
	bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WwdBIRdGsnaiQ+Im5JR24OLquriGiAfpZcVLydOHZz7iwxm2bFmng5QQvz6iua52w
	 9c8sP5oUIjXlkZqb1Ff94n0Hf9/7YCLOIO7PmYwVlfB/Sz8XX97m8buvbA/ij3cWZg
	 j32xkALXPtyJJqJPMUkIdWPYclq1Y+4iZk6qL60MlgNiYBCy7rhKjbuFE/QnfwKRhS
	 aUVriRcsxt4PM2sscbRAtvqGBBqBEynghJkYes7R5kQt2Vf9jc3jcu3x3o8OmQTVZi
	 zGJtPK0nzle6mM5CnhTbPfbxRocKL4vATu9WM/nFGkoIb1uCtwg/nNSO7HMxbCxk8L
	 ycbPmkRQsJW8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44DA36081A;
	Tue,  1 Dec 2026 09:42:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 82DB13C0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:42:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 73DB040087
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:42:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1x9ngc6lprtu for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 09:42:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1500740024
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=b6kr1ut5
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1500740024
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:42:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2BFE24E417EF;
 Tue,  1 Dec 2026 09:42:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F1DA3603CB;
 Tue,  1 Dec 2026 09:42:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3811F11EA0B38; Tue, 01 Dec 2026 10:42:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796118134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=rvRWo6dqGXMe89+3JrZryLztGAtqp7HKO+XlafHV3aw=;
 b=b6kr1ut5+5Ytxy/Y5fRhBuAYhOd3vyMzVZf/qleZQLqfksKBHeZAtSFNRUWXQIRmEEn0gS
 a2Db1e3OCAQHqVROCgFApPTI6K8cScXuTtXBWKIZ1lI8yC9aw7YCbJRv7fS8aNwo3IUw93
 l9IijLVci+1SsSVKAOHOCce141rv4YYrf/kiDofla7XLH1lbPx0kBivNLSBFDvqLRsziwC
 lIYpCW49jUVrv0avCIJIBV5KU0344h4NQI+1yhFwty1UR6a6sQYOOEaOEZPBWTD3AHpXME
 +tk5FOktGozTNMhR4WEsA1i/UhTmyrHV3JPfK6iX7sPseGy9mcztZjZn6E3GhQ==
Message-ID: <0cbf3fdb-3e8c-4bec-afcc-203a5ebaa786@bootlin.com>
Date: Tue, 1 Dec 2026 10:42:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
 <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
 <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 10:24, Joseph Telaak wrote:
> Hi Maxime,
> 
> On 12/1/26, Maxime Chevallier wrote:
>> I haven't looked too much into that part yet, but this seems like a shortcoming
>> in phylink itself. Can you look into why phylink behaves this way, and
>> if there's no justification, maybe address this in phylink ?
> 
> I looked, and it is on purpose. When phylink gained EEE management in
> 03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
> behavior for MACs without the LPI operations, since those may still
> handle EEE themselves and pass get_eee/set_eee straight to the PHY.
> Disabling EEE in the PHY would break them. The same commit describes
> providing the operations with no LPI capabilities as the way for a MAC
> to say it has no EEE, which is what this patch does.

Ah alright, thanks for looking this up then :)

Maxime

