Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24223606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 07:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=15oMikBj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcTwxlfG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E62054046C;
	Mon,  7 Dec 2026 07:09:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NCY-seEF1FxB; Mon,  7 Dec 2026 07:09:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 676B84047B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796627390;
	b=nHg+tWrZ563Ew5FSM4kADzqzXIdPF8f3U1RSQuyhJx6mtmFDxnkwu7GJnvLjTVrtz6y5
	 s4L1jts5LF2CsEnEg/OrEGuOGsXlWEfEQ4MJ8lwZz+DUZeibSHLQr+pDvXUZ+VzDNnYet
	 qw92vgBis8Dsk3X+r2ZsPVVsx9HjXNhux0kwIRrNJVaUIIXwiKMBN7G0kVQxC+BJ64mOQ
	 r29dTWbzObVRJYmrcX4EcBFqDTVnRmB+6FsJiMZ73FFHCgtELsXe+Iksu3GWKQ05iHO09
	 tdRjBQMEJ8f+W7DQz5cVS22vdxtGzRjHGd/oLKIkMJfCZuuGKgbGqXsizADPdwmAWKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796627390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6haP3psc99jQ0R9OOeJ5SCa1oKVR+HpiGoxr5uFVOE8=;
	b=d4lhJ2gobjBIUJ3IXubeoOPG7yUXMZRdDT1+DW757D3Ixv2TF9e6z72DFjhoj2szY3qM
	 z21Nc3e8hIrFGykxpUULBSHmXjuCa36DrdxnTy6XhI0O5DgKtoxfTn14Yhkur1qpI5Nz4
	 G1A2mWqR3J6dBe8LY+uB7NTIEmabvfaDEuApeNk/BMN6cJld4sTYsA87v4s1vhadF0yPV
	 +OF0XWSl2xVkJq55Mgf3h7+QklfXYeheYfI4VI67xggLsvvT09vUWGCCqlNPMKZeKHSWr
	 xehQxY+Q8VfRzmU6V16d+ipTQQGJcHi1tLwfzjXKQ84AQZQdzER/8lSPoxlFdZVpOhg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796627390;
	bh=6haP3psc99jQ0R9OOeJ5SCa1oKVR+HpiGoxr5uFVOE8=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=15oMikBjMPSDMo//O9vKa0rQ9of9nrbq2rkPXA3X18ohaOzQXab12+Wt4O3EHenSz
	 bSUvdvAEo8ZYdebvNRa1v1v52iqozLfmIVvDDS8aEGoA5wNwq+JE/rs0NtlA81UfLR
	 vUGSZODdRW3NmADnf7CcbWwYozObdXtgRr1ymWvBP9FYfyed7OIUSms2pEM8aTLoJv
	 H/r9wDfFGxiM6w6R+k6eNy5fasXthXawe8aHViZIqi2MBohVsf3d000mcgp+Kwan8I
	 hrYBmobmoWPtEkfAKeeWKkA1f7Vph93B4l7o95mPpjf80xI1DziWbvYqGqRTPxe7Pr
	 +jbQKnrd1LdgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 676B84047B;
	Mon,  7 Dec 2026 07:09:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 033A2325
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 07:09:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DD50660608
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 07:09:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xCO8WJDXnh_A for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 07:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C6856061A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=sashaneftin@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dcTwxlfG
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0C6856061A
 for <intel-wired-lan@osuosl.org>; Mon,  7 Dec 2026 07:09:47 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso3036834f8f.0
 for <intel-wired-lan@osuosl.org>; Sun, 06 Dec 2026 23:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796627386; x=1797232186; darn=osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6haP3psc99jQ0R9OOeJ5SCa1oKVR+HpiGoxr5uFVOE8=;
 b=dcTwxlfG6OeclV6jA08980s/6tJYq0CEn7x5KMuSBmAz0tGV4FRT7/NsdACtjogpZ1
 PMwp7RViWZ3gua+X+nSXoyuuj2ENt6TFiR2TQ7/YWXyzJUgTQSfr2E+jQkgxkdlqVvsM
 8cTqwaOZ9SbZ0D02mVXYOO5Hgs2saH+ZjTco8AVnTUNLVtVm+3yEHlaQ5sraQtOXT11B
 mslsL4EQsyDor3qN0Etc1NKGJVnxkXWDA0lG1AmLlgSIICkTSWeKte+89/ccbdg5IATa
 A115OOX4KstvgJqsGuDQeEOH5HiF74Z+E9e036cKV4P3ieppqvB5Jj/VChUfqLT6xng6
 caKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796627386; x=1797232186;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6haP3psc99jQ0R9OOeJ5SCa1oKVR+HpiGoxr5uFVOE8=;
 b=qxPAkwWxmKlkBfJ/ZtQ6RCEVvSUGNTqic8U5YM7PtMY6fZRMPZZMPDBIrPOVCsnC+n
 apW9yEhhVQsKWYHf76IM/SogSq9udwF7NY1zV53pH64flAZV2Hex/CKty3N4RjkGsBy3
 naQwB7g6RhfzenSwLESh5btgJINwmglApV1geLByexZbysWqcqzsRcGFhSF/ibOSJV/F
 lI4lh7+hGBgmRgBdS5oJZCRcJif5uWaRPV2iyw2oo0hK3SUM4inoGJbihjN5STfLcV/4
 GBUn1KaaMeZbFK2XEF8s/v6LTVRjz7SUDZ+aySy2M+nZRZTvj7T4tyYCC30ESQIqfKpI
 IllA==
X-Gm-Message-State: AB4q+uHr+5q3Nu/J9BzyYp3ZicT2F3t2zwmp8n9FGUE2IXoi4RVFprn9
 pTqyUeup2+l7qSqoGLp31ihXnmAQD7BVHrcGEjtKpJWDi7DFegRAxg5iH2JMpolm
X-Gm-Gg: AZFdTZeP+3MIi5DyUGwc/gORtVUlrrDc0uUfoz/1Y1qNbWQjG2J/rGFKC9GIy07BDl1
 OJXjdbMSRLp50NZqYweu91kpv0uEKWh/a94BlLYf0h1pZ0Xe+WvfgBAQ1sDwSuoZ8ddAK4ksDOI
 X4sh5MJk+gEb8hQgdO7BKFoh2ys5l9zBk8Aumx8lR59bBIiT85FsZMv5bif+Pyhl2NWBSj+JbU9
 iUgmg4TeD/BwrvdwZDjqI3lJwpbNlSWUV3rSLsjkvVD51bTAsbDdOsSg1nrkG988FbgTdSnJpZT
 Hw1fwM1urtpOXdb5pEUoqq9wmJAhI7nscjnn86z/Nu4mBBn0qGxaEUyewsBqZR3uVsymiDkbvkM
 LdxIFFDZyTB/HzrjyhhqjAGVUBCd3rYo201O21JlfccP54HAkW5CUTHnbFvt+JGI8Vjl1WqZnwO
 hIb0RkuECmiba4419Uod3xcU54Bfn2rd+2uQ/P9UgT4DSrcZftYunwZ45usDBxT1Tp6Urvm2M2z
 vy3pVAVXv8zMpp64eYNi4OufUR02MyVipM8nonncMSBWEhM0/GcPgEhzkNfMZb25gCQWYdyOCcD
 iVkvCZ7z/37tlxEbCu/jKGboPE84TkvNk1Zyb1jU9Lzgg/V3Q3wqeYOEKBSrKXBMcxiYmvAUoMR
 i7t15Ww0S555k9UYlLHZz8WISxc/2rAzBpFvP7H7s
X-Received: by 2002:a05:6000:27c1:b0:49d:7da6:7d4a with SMTP id
 ffacd0b85a97d-4d1ead4f51dmr13529520f8f.34.1796627385561; 
 Sun, 06 Dec 2026 23:09:45 -0800 (PST)
Received: from sashaneftin-pc-GB-BSi5-1135G7.home ([185.175.35.55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f363b8sm22027848f8f.22.2026.12.06.23.09.44
 for <intel-wired-lan@osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 23:09:44 -0800 (PST)
From: Sasha Neftin <sashaneftin@gmail.com>
To: intel-wired-lan@osuosl.org
Subject: [PATCH iwl-next v1] igb: add support for rx_symbol_errors statistic
Date: Mon,  7 Dec 2026 09:09:43 +0200
Message-ID: <20261207070943.361437-1-sashaneftin@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Symbol Error Count (SYMERRS) register is already cleared in
igb_clear_hw_cntrs_base() and accumulated in igb_update_stats(), but the
value is only visible through the register dump.

Export it as "rx_symbol_errors" in igb_gstrings_stats so it can be
retrieved via `ethtool --statistics`.

Signed-off-by: Sasha Neftin <sashaneftin@gmail.com>
---
 drivers/net/ethernet/intel/igb/igb_ethtool.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index 4b6a5d4b5ebc..7b35d10d6393 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -41,6 +41,7 @@ static const struct igb_stats igb_gstrings_stats[] = {
 	IGB_STAT("multicast", stats.mprc),
 	IGB_STAT("collisions", stats.colc),
 	IGB_STAT("rx_crc_errors", stats.crcerrs),
+	IGB_STAT("rx_symbol_errors", stats.symerrs),
 	IGB_STAT("rx_no_buffer_count", stats.rnbc),
 	IGB_STAT("rx_missed_errors", stats.mpc),
 	IGB_STAT("tx_aborted_errors", stats.ecol),
-- 
2.53.0

