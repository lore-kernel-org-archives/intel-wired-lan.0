Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B73606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 09:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fodEJ1/e;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NMpqazg7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E01858100B;
	Tue,  1 Dec 2026 09:04:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mtL7HLvi5DMd; Tue,  1 Dec 2026 09:04:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B608580EF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796115880;
	b=MaseROoNpG+8cfARqX43wJzBknrSPknFl0DsVEkuE/VvpeQmC0ftEIOD9OEDy1GBHWu7
	 Ef/yeXfEP2fRNxHhOjYmjOKh+T63wEDzgzm6mhSwy0NalUv+/ZrmwGxgN9RVooBiU5dd6
	 +WmY7S4TyHV04Q+6Cu4i3mAGfhmaLyo0H6v8Q+e3lsI+1pkdsJQ3yBiTLHWYYz+RVqXzv
	 3gU4k7G0+pDVpvqhQD82RvFwfnYt5in59DWA1ef+QompgCh3JQHd2ktCr4UZCJ/kqxzR+
	 EGUlnOnsyqVM9txbB4XvRJi1NjvNU4OHSjyfM06CDyMxRmLTJlfMCc+zJ4UHC5FBYNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115880;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
	b=jC5mZEYafLl/hn8ShWdNExzdFEu1fEL8Br0miTIosYadoh57lilGbdpeQo1eYS7ymJMB
	 FpExChzJ7FoC89IEPe7BzcU2JUWJlovsVVFyZUnyqP9Cf4jrwz4/kaOduthMSsCqU1lOV
	 rqZpQCGU8lhevQ/OwdB51P7kruqPjcmjKB4U/3WgLZm7AFr2hPK47XOZ1AaheDAQBJrU2
	 P+3g0jwx8fkqxVZAocS4VCVoltKmB1EB2RPPG+GCchX5E1nQewGRc88rSDtGbVDC8rDhv
	 cQ1EMNvBfezH7iMVLdLV+eN822o2wYDCRDNMfqfzOe7OhmxFXmcE+6o2cVKUG+4XgIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796115880;
	bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fodEJ1/eyu915zGV1/3hivEu8/SKVsxZW98bzsK9KWyJRC5Bo2il5Gm9MFUO77z/R
	 3QZTU9oLtTKiarGaztA40GgE1HXDFYK7fY/mmEncWyQxLDS6j0CJkwWohopx7pOp3U
	 JdV4/gXKe0H5q5/KatA/75EFK8yJHLCPZQI21G07UNyDAKkRYws9UtwT+pjt8fWX/g
	 4n7SUshz/gGgB3oasDGYs8eoL9QfsvLf+GzMjCTTZAV6gaBh0QI0IsviizFRz+DyQC
	 ESNOagMvDg824fmG5GhrPz5nOTpvl27llZdCadXgdTQoKIxwcm8IvjSpKq/ypPtlrp
	 ENAVczpHedYOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B608580EF9;
	Tue,  1 Dec 2026 09:04:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 87ECD2BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:04:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79A6D6081F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:04:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LseuBCOzaUh8 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 09:04:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC4446081A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=NMpqazg7
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC4446081A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:04:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1559A4E41750;
 Tue,  1 Dec 2026 09:04:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D8313603CB;
 Tue,  1 Dec 2026 09:04:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 37B9811EA09C2; Tue, 01 Dec 2026 10:04:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796115874; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
 b=NMpqazg7A9Hv39d39ESG4yvnrFrOs3LzrHiKVOpCuXxB9YG/CabmE6LNz2WYeJ0XUBSQsF
 /opuVCv4q0c7YP7yqDJdWMRMVq/AKBGu3M/SZAU3lA+71sGniX4gnPgwSgPOasLMNQfEng
 NGecarQrkZA+/s+P6KKTdgudGLaQIbfeO3Nw+dX+qjk09OlcACsMuNpPzilK3dtXKEet+t
 6YKdy1yEpTXkxr0n/PSZfooarXpzeNBhqjsNeLuzQALBl0KBkseDCmp+PTzQaPEAxyKc7/
 5SB+tpAJ+qfTv33jHriKpXnkoENQ6Un5TeP8qAwTRsGOOeytWrXtjvAjUKXvqA==
Message-ID: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
Date: Tue, 1 Dec 2026 10:04:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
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

Hi,

On 12/1/26 08:21, Joseph Telaak wrote:
> The MAC has no LPI support. phylink only disables EEE in a PHY when the
> MAC implements the LPI operations, so the PHY keeps its default EEE
> advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
> once a second while the link idles, and a link LED offloaded to the PHY
> no longer shows the link state.
> 
> Implement the LPI operations with no LPI capabilities, so that phylink
> disables EEE in the PHY.

I haven't looked too much into that part yet, but this seems like a shortcoming
in phylink itself. Can you look into why phylink behaves this way, and
if there's no justification, maybe address this in phylink ?

Maxime


