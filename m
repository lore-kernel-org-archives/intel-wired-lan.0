Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69FF606A32A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mG1GxQhi;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=VoQ1j+Lc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98CD5406D7;
	Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gbs_Al7Frg9K; Mon, 30 Nov 2026 16:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5060406C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055725;
	b=pn38uJZA3PBUBG2n9Yi3Hia/HU/vyHgGHwYVQqLhfRoMEOsRvtp6mLTDuvX2FAZBGODu
	 8FQkAGfPeiJGfBeaQDV9tHX5sITJesZGv/5xC6UKsRHTu9RFSA/li4iPf4WXpG5e9ofLJ
	 W9guSlMa6CM6FsbQ0Au+Y5STgF1LjmR6qzA0AO4ICn6+SXqgo+csEIErwg5hirKWL/YX6
	 aqWZ2K//b+ELthxk6MWVEDyVZaknXjaWdOQQZdIbAP5qvhGnMu9Cy9wWsN5g9VIxIp7v0
	 AX/58dpic4UV124bGVuxbFy3UsjW9SJfkI9ozBTgz7jrvqUYNZ01lZ8MRVusirUX63g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:
	 X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3O++9cFaFQX1xStaQ4AA838XUZsWOaUKNYAROFpPYxk=;
	b=AllP6l+3b+kNc77OyNVeBSPYme4piseeVl57cryysgjFofvkZPviJ1jBbYDfVxay30Bn
	 EG1UBPpIcLYeldv2wHmSgw3arFm1wJyu5StJWaByK5dzFkWjnZqzmmECN269mb6QN6n3V
	 vr/cQsAvAZvYyh2qhf2mV1GITUn+7al/MbV0HUmCc8qadr5qeIB85QrwFpiVn8iZnZdxS
	 kY+97d6OxZ3v9ZDxxQzNzxEg/Tlt3Ebts7HA73slBH7OIsGmDbUZ22VmO1HUbyCg6pkKI
	 IFouY+vxxtG9JInafWxflD7jfRkxiGGt96/oPcOg0TZ+wTogODYsw7yk7zgC43txWOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055724;
	bh=3O++9cFaFQX1xStaQ4AA838XUZsWOaUKNYAROFpPYxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mG1GxQhi4p7/TBgsMu2Muvg2w7sM2xjatLUqH/3dQC4aT9CO2HidL86CXVy0g9M6o
	 fmoZumYnY0k5dbwMqmBgC+3FL802Fb8/qYPhUq3OnaBaeeIWheLwdDNXU8LvHRyGgV
	 5p3E8rrGg4P6bzloXTQsi9iYHG9JaWzXHZN0XOldiLbUqHO+7AMO7lfR70X+C7ahqO
	 yt3e6Dh2NLTWA5d/hd1/aE83lwn85veEoAKI8sbiOmrEtwXme3iL393sbXciE2ZxmX
	 fRX7wDOQda5fHIjlF1aZN7Iejm9apxX2RfGBt8+sITL5bpqjm9zvurF4ECiCi0y9Xg
	 F23tA+gCLVK7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5060406C6;
	Mon, 30 Nov 2026 16:22:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 506713C0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 02:40:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3665F811E1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 02:40:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iQ3nVUswXMYl for <intel-wired-lan@lists.osuosl.org>;
 Fri, 27 Nov 2026 02:40:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6DC8881181
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=111.22.67.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=111.22.67.151;
 helo=cmccmta8.chinamobile.com; envelope-from=guohongyu@cmss.chinamobile.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=cmss.chinamobile.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com
 header.a=rsa-sha256 header.s=default header.b=VoQ1j+Lc
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com
 [111.22.67.151])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6DC8881181
 for <intel-wired-lan@lists.osuosl.org>; Fri, 27 Nov 2026 02:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=VoQ1j+LcGGCNpql5SU2c1GW50pDluITHYJEKGAhh7QuT7sGt3bw0dIAV0cK6LZ35M5Q3j6ZHHwsI8
 YHtBowgH7ECrKn2Q5qh1JqpBBHYCj8HsJrUAvviZZeB48ynBdluKyz8bzimArjADSUlQgdbNBYBixQ
 nwxIQsa0msJiwYos=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b08ed8c77b-9d0b9;
 Fri, 27 Nov 2026 10:40:16 +0800 (CST)
X-RM-TRANSID: 2ee26b08ed8c77b-9d0b9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from localhost.localdomain (unknown[223.112.32.189])
 by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b08ed8fe63-82ab3;
 Fri, 27 Nov 2026 10:40:16 +0800 (CST)
X-RM-TRANSID: 2ee56b08ed8fe63-82ab3
From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, alan.brady@intel.com, 13057616121@163.com
Subject: Re: [PATCH v2] idpf: fix vport_id used as array index in MAC filter
 async handler
Date: Fri, 27 Nov 2026 10:32:46 +0800
Message-ID: <20261127023246.258100-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179574583226.3135.4850818709708500001@kernel.org>
References: <179574583226.3135.4850818709708500001@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Medium finding is real and already addressed in v2, which was
posted before this review ran: the handler now returns early when
IDPF_REMOVE_IN_PROG is set, before it looks up or touches any vport.

The Low finding is also correct.  The old code did not just read out
of bounds: when the device-side id was in range but did not match
its own slot, it removed the filters from the wrong vport's list,
and when the id pointed at a slot that was never allocated,
vport_config[] was NULL and the handler dereferenced it.  v3 will
add these cases to the changelog.

Returning the slot index from the lookup instead of dereferencing
vport would close the remaining window between the REMOVE_IN_PROG
check and the vport->idx read.  I can switch to that if preferred.

pw-bot: cr


