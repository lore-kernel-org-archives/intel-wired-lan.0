Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6364606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 19:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=C6Y+tpan;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNqhhFyj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75CBE60684;
	Fri, 18 Dec 2026 19:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FBzMbnCqrZfE; Fri, 18 Dec 2026 19:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B86EA606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797623333;
	b=nV0mlOWVeHS+kcN7s7wBcQ/eT5IvZF/j+VuM4G8lM8wuh0n7hjlQURPW1FSKADK3vl2+
	 Sd1vtgG5BFDoLrT52cQtMpQX5730Xq3VmshahsLb7zmOhMKHzad1gJliESWh/G0D7N7/P
	 FTGb0oVH06JMcmAcakVzWtTkqrqMCbYOQXR59VRr+A9yPmx2A1ZVVbo2IZSf+0ybIPqJn
	 BwN6Hj+wVFUh6PLA3CmqNO8xa0OKz05QvQ0V3tseq/JrvP2TPndDqzlz+L0mzMdlQh42i
	 qVpsqlnGgtav9HfL5dTVqBTheQpvErLZCC8JUhzbN1H95Gcy1OCsfz1ECaoPP/YXBTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797623333;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jzkQUhAP9EFiDIcsZjt1H9LZiZ2xje57jFKosuv7KBA=;
	b=ei4V7ERpoT24eNUPRpeATGb2SjdEKC43v/TPhTpMLmfTQfTTsH+YlFLPi87Ylje0G8uw
	 TR8Os3d8AoKPNKfuQjbOA3DxhQnjvcnNnAZq1BdvYGL+i7v1xrfHAjRPt+WO3WjTdd2CZ
	 VvxcD9NPxoeHw6wzsTOv9C+WGwpm4OMa4SggUrQYdHVL7kr0+IP/u3Xvfcm6D+f06nxtH
	 hL8KeVjvxUSHkJlORhE/9vrsZciH+paRa5WoyZ8vyNj66en+4lPOwdUA2NrYT+nzeWfdH
	 EwHuTzLUxL3MibijYhuB2rHiDDHTaMPH2kkOpKtLrFV37kypLiXpGLELKihTcmgCOaA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797623333;
	bh=jzkQUhAP9EFiDIcsZjt1H9LZiZ2xje57jFKosuv7KBA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C6Y+tpan8G9/OhLOGgP/s/g5yJ6n0eHbxcH9SoARgc8SjrglN1+KO+oBZF87WdCvi
	 zRL+rRuLUGeL/FKg+TDNVk17mBP7Z6UaRN2duigk2dytLH7r4C/2IKyb2YQIz+nXKU
	 pvT+nNYzHZOrtTfP9QDIm0vQ8uaUlciM/J7SgGJaTBchTF7Z2XUY/5K0Z08vEchGST
	 uS4OwnUsPBIm7V+7212dvg7E/DWjoQuUvmnW/NzQxCdx6D+Or3xgXVemQROBPp2I+t
	 kKc2j/YZzcYwGaf5W862n/I1seP8Qhfz8CPv8utWg1ejsjxmRfcPegzh2EKRm+KqF4
	 SPZM8ZC9/K6pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B86EA606BF;
	Fri, 18 Dec 2026 19:48:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A46E6D7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:48:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A1F3340D24
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KMyr6TmIvVsk for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 19:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A34D340CF3
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HNqhhFyj
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A34D340CF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:48:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A9204178A;
 Fri, 18 Dec 2026 19:48:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DB01F000D9;
 Fri, 18 Dec 2026 19:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797623330;
 bh=jzkQUhAP9EFiDIcsZjt1H9LZiZ2xje57jFKosuv7KBA=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=HNqhhFyj1ttQMvsyWIVjuE6sR9MZjOYMpf23RO/f7Hi0PK1ASUxjB52c+VXFoU5Z+
 /1Y9hZ9XkOeWyjFO12217JAeGk2zDa2QmJ78B5PsmE85Al9hosQ6zyCA/FlzSKQ2Wy
 lwWbqfsjwNYiVC4n+6ppjyvOfXuZP/8L5fFJoChyTItVjEiNB6eTxc3y4GdSTWLNGS
 96psKhhvgIqrVsad1gCHHeYwyDLtIKfJqAcFA9iDCl10AktzwO1h4qsfTMqKgxzG8c
 bc/5JtWF4BsXiSb0rD3ntuuu4lsQiX30nAoJBCEWB+zdP4Fu2TSvng1Es3PlSm9/PE
 EA2GPJorRgKEg==
Date: Fri, 18 Dec 2026 11:48:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
Message-ID: <20261218114849.7e7887f8@kernel.org>
In-Reply-To: <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
References: <179670319189.1332326.8872307673988752534@gmail.com>
 <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:04:36 -0800 Tony Nguyen wrote:
> >      Changes in v2:
> >      - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
> >      - Drop Alice Michael from Cc; the address bounces.
> >      - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com  
> 
> Thanks for the changes.
> 
> Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

To be clear - I don't think we will directly take patches tagged 
with iwl-* Please take this one to your queue
