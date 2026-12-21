Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08444606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=g5OlC+02;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7TWt06S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE3D760621;
	Mon, 21 Dec 2026 14:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SUcXyIG9IwDB; Mon, 21 Dec 2026 14:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4C2AA6067A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861776;
	b=OLSz/Wl6mVnNNgg30JZS4X2Cu/cWNssX+9oQXXBF1EafhkVVp4wZ+roGZWTujNqQ91K8
	 F50v3lyWXRVqtyJ0Bqhb/uPqezNIL/ykrpTmtU7jNWmTWobzEra1RXtzQWvMvhngRY4lk
	 xibuDOGWphM4C3SrF6/va478no16yHXQAcjWeuBhroh61XqkF15rfCLFbBhPRUGDl7Qhh
	 DrOPX6dEviiz3sE0kM395D0rkPIZvEQxlTeibpBsiKT+n8kW137UFNMZO+6ABEgbEOFPV
	 gYHKFc7bnJGD1uZbzyJF7tGCkU4DLRK5X72frzBuwgHVszsnpWbRbbf5Xj/tWpMWrKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
	b=HVIcJmBkxjqpB3w7xQradM7iTykqtrkUQCszXMiKL+8JQQ7ScVk8kilVySeXU55lonQ2
	 46v/9tUdYo8RQMOKCnhIf3p7xppGVE8RjF8/++j6msT7DRO2/ZW19r5JD8BoUoWkKYA7H
	 za19Qi03deoNdY+vfh8zAVZLteXpKvezI/aef78D7nVKqYAv8l+d79bRGL06l7rQJH9pD
	 oSvsXUfRzODdipNz7+STvHu5IBWCwF2ONq+CC8bqP8WXjgLle3Dq+VJeOopp4RihqHBog
	 SAmcTB1ePwLlYJf6mYU6+r5cT8NpCm+kpApvp3kS19UeLQrBxHyE/yK8XEbzXC7kM2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861776;
	bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g5OlC+02Ugv224Lam7gl1F2QsDGQCMneFiuDhX31BuK5yJSf2jv8LrdRfegMQOkGk
	 /qBKZ2ONM0vwzkjnYry626G6ZSsYsiWfAqgHDJ4q4V9Yg90vSt9iqxwCHmY01BVujp
	 U7JgDnBHuhU44kYMhNqhYSuUpJhdsdJ5D/HSD3h20yKKaYUsCjfB5A8b9my1I9qw4N
	 FC8wZjw7V6Oh1Qwdup1j6jO6x1FMrHn/cox2COsx3698TOlNP2IYHjms23mIIiCgb8
	 SkTArWHgLlyNe7RFs1tVfMfPvqHRQp/wjV3fgU2vNnX2y0yrtYWoSIvRH6aET7etWX
	 DHQrEhm9pCHPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C2AA6067A;
	Mon, 21 Dec 2026 14:02:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CBE3C330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD68B400AC
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6kioWzuGTINl for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:08:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 062D44006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=U7TWt06S
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com
 [IPv6:2607:f8b0:4864:20::112a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 062D44006F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:42 +0000 (UTC)
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b8ef564b45so8403967b3.3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822521; x=1798427321; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
 b=U7TWt06Sh0cVffNDxI92OY0lzhQuB0x2xYGwE8mHa7kNYJU4xDWvPyOEmCPtpseUKg
 Ot9cK80meBaVf00NKOpa5YU8upGdco4rYyWV5hhV4mkyqzQg9wnksPgcH6YG5ztbsKon
 N/oMedO0hptbe2IXb0fAH7i1m+tyEdVZOQRgQj75WVB8YquKrbRFR8uOMK+ltD3l+gpA
 n7qTPYcBQPk3LEZ8gKA0uIBKwgTp0M0pX23aH72e4Zomax1qeE09SXGyQIb/E1H1WE3f
 BfcmBnOX9nf7IJH/X/cQ2I/hJwfQtONxNIi7XcWkypsAhgf7sBNkLfw2OKOAB7lMkowW
 /rkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822521; x=1798427321;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jh4H1H0+HkwbxGkq66WoQIrtewU1WpODsa2IoTiUrOg=;
 b=g4RZYcm2sWcrHQwb6o9pG2pPfEU5nJOLVUQdn6juG+0wEPwTcjm8yPkNSFL0Vj1XMz
 /N06/p0jaAa8wbmw344nuVkEF63kove+9Wg527EB2t9AqdrORJNRnC4mSOTn7AXP8oTr
 laca+gB0rITM4urOs/LeBr9Zp0O8Q5Ay5VGOFbwJXw+JxTz/VIhUzIOKhl4Xom9hGnWA
 482XKj7cmFzCXb/An2l7Sc2C4tCXFkp+Cx5uJF5RWStSCuz/g+d/h+rF4rwSvGTv8xme
 fRH1bCI041MKEl2VSNeoNA62gm2Ftm859QAtl8VbGznXqBTlK/zrp4kLGNxYyfH8qhje
 cw2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGi3TKPT4WBPe7Ku0dgm0f0h0giDPCMaFIJhFIFtUtjZacGdVLRl1vlfbebsaMgQrnQOljQwk/BPuIsFlNUtiU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFRQDfk8vTb4/yP0+gE2L3hZycQF3SQqSWY4uxPndsR/zIH6RpW
 ZJRnXo+s580c+QJS+ttACnBpLDFLWdL4UunV/HVgwdz4MIWMOwaHBzNf
X-Gm-Gg: AZFdTZdbLvdFZCZJNmQ/RbgmX2i8GuEwlrnagbFCTSgQK55BKA0aNwcKMEadj2tup26
 80krAYf29dL/bgiCMN+cxdlTRXAvDFcsVOqnGLo5eePahYN5j9r6AfjEmwmWf1m7COnvIYcTUVU
 LdH/6Jg8pnekP+fDNIraly/OEBEzc0qSFVXOTRdWlrmBRssPwzRPpuEOLeTcHiGwOjgbxuRsEZl
 hzUzXzFWpy6ziOcT0KagJ/F1lxiXaW+GLU8aqH9s307NBwZUMid67MFTBQ8AIEzGw5bql4CZAgY
 Oe0x+pwaX7k7L896kK8W8S2e/rji9AqSHZ4s9oKV1Oqcgn6mh0ePGBgNFYO8mEYkGdBc+sVFKni
 UUIed81TT62PhffwWzTD0ES06O79GbLLyCx3vaySDcTvJ7BBNZL3AIjwWREIQsPHvnel/JXjKHG
 WioN356nu5/jdjGimdEVTGwzGknJ4IMJSU9wI8/fongcuQ8AOWXp+lTiENRL3HxawDX4Savm+W3
 9SUcy+Zheel8J0+NFNJF46RbnfsSJJDLb0rT+fXhvnH/tepLih0PB/KxqEBGtKuspfEIun4esm9
 FLoDspPMNUN2SIXNqcGy5YGJpKwe0F32uvT5S6y2sNDwXRMD0Ml/IkY4g0E3hXjhdfMjvFVgMyb
 Odwmrz84=
X-Received: by 2002:a05:690c:300d:b0:8b4:fc2d:2fbd with SMTP id
 00721157ae682-8b8e335b0cemr17344627b3.22.1797822521468; 
 Sun, 20 Dec 2026 19:08:41 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:08:40 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 3/5] i40e: fix SCTPv6 counter when a rejected FDIR
 filter is removed
Date: Mon, 21 Dec 2026 03:08:33 +0000
Message-ID: <20261221030835.2626358-4-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware reports that a sideband Flow Director filter could not
be added because the table is full, i40e_fdir_check_and_reenable()
removes the filter with i40e_delete_invalid_filter(), which also drops
the per flow type counter. For SCTP_V6_FLOW that function decrements
fd_udp6_filter_cnt instead of fd_sctp6_filter_cnt.

The SCTPv6 count is then one too high and the UDPv6 count one too low
(zero wraps to 65535) until the driver next replays its filter list, for
example after a reset or a Flow Director table flush. Both counts gate
input set changes in i40e_check_fdir_input_set(): a stale non-zero count
can make a later sctp6 or udp6 rule that needs a different input set
fail with -EOPNOTSUPP, and a UDPv6 count that fell to zero can let a new
udp6 rule change the input set an installed udp6 rule depends on.

Decrement the SCTPv6 counter.

Tested on net with a KUnit run in a QEMU guest that passes a table-full
status for an sctp6 filter to the driver's Rx handler and then runs
i40e_fdir_check_and_reenable(): without this patch the SCTPv6 count
stays at 1 and the UDPv6 count wraps to 65535, with it both are 0. Not
tested on hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: efca91e89b67 ("i40e: Add flow director support for IPv6")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
The -EOPNOTSUPP return of i40e_check_fdir_input_set() was read in the
code, not run.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 809ba504b..fc7db969c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -9686,7 +9686,7 @@ static void i40e_delete_invalid_filter(struct i40e_pf *pf,
 		pf->fd_udp6_filter_cnt--;
 		break;
 	case SCTP_V6_FLOW:
-		pf->fd_udp6_filter_cnt--;
+		pf->fd_sctp6_filter_cnt--;
 		break;
 	case IP_USER_FLOW:
 		switch (filter->ipl4_proto) {
-- 
2.43.0

