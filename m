Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DBF606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 16:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0C9QotRq;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hME1Yudj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CD3040566;
	Wed,  2 Dec 2026 16:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dwd9LF7O6km1; Wed,  2 Dec 2026 16:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60C5A404C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796228368;
	b=kbXiFstJBsqG2zw4kI4VhYFmjHZcvE7lAsyWHJiRa3qaVy4ib42DYYcCpcG6eLxCPHmO
	 MDwAwEEl6RCsj67Pa0r9fbyXeZPnGlNUJpzM4nEF0JzB1uoPqVddULnUynobMvWhaZEt5
	 zDcmyABoZz2JTCDCql7GS5yUqhrW6yB3t6Ut/x1oLtf4i9Yz1PByYkGcP/XRTM1/OP4GT
	 npx7f/4nY1XZFv3Cf5BStD+6sR2CgXVKGkKE8K0WcDk78i9Ujbs795Bs0ZdUn9xjY6kgW
	 4dfAJu3bfI5a7Ie+M+1+dYX0fk4KCb0E/lErPFs9JEGCFSMqMQkrrMxMWrqjBxcyttQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796228368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
	b=UwbkeJXXSQNLzcrlimDL4vk325Nney0+PYKhYBjTN7Gm7chUrUXcYBSILJdJnDYPYLFj
	 c/pKTGFTpK+s/yRY8LuZmw+EdPQsXSFJw5b7EeCTKJ50NK4I2FKaf/T3uYcC2VGxCtZGP
	 X9WgXXSXtODvuYO9thJSN8Ti+aI94cviqhW7AAYGwPGUysVhxBloCdGnFOwAvc024meif
	 wxYbn5QwUl+0b7TZo3aNkSpxhecA9Wg/bnqtbuaqC54XhSuHzdb5VnEULM2JV00qjB6vC
	 j27DyFi0YKeKRZeYIKdPVfDFRb6QrEYPYqmGwyVX2Jbs62GvnFU3wgiqfkkUmnOcGgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796228368;
	bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0C9QotRqjVifkU5thZPpQoVI4WSljeSCIUGUiI26OoaM46KpNHJIafGL/1nj4I781
	 9gaYxpcSd3zM5trlvZDlroDyzhJ93aaqQSD7Bs4XscxtkpD3X+f11US8Vd6MmINePs
	 XFBmN+MmStF6JDv72BJhqHX+I9kFrXA5rAt09EjsdnxurZqBlwGBUxg15a4AGR0nWm
	 V2QhUrBpwYzYQnQ4kpJvxT4VblgADgHa6MqvhH35C+THdVPNE4UtWWV4ujMuNVEjR2
	 8QJM4f53YQ+8s89COPma95xkXF9K4fp28yY+kaUph4I2KH4VHLHeuFDB5kBBYTJrmC
	 qt28lQvZYe4aQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60C5A404C9;
	Wed,  2 Dec 2026 16:19:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E2A1325
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:15:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5FF86403A0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6rGmmS9AL7zS for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 02:15:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ED60C4010C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=hME1Yudj
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ED60C4010C
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:15:55 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 615903F7C2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 02:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796177753;
 bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=hME1YudjT5lT6PKYEAnpO4qlW5qaFOp5EfobqQqHKDc8eJtuWcnzReLucU8z4Lizo
 AjYnadTULv49cpy0Y7efhKcvrLMdIsJD8mtLjtK0H1D02GbLPkBs5uRC0hfcAomd+5
 1c6s6JoDg1kqMO3e33NuL17HANd9p1gEBIp7kjdyzFeQ0OElI0gmVCfTauhufC4QDZ
 s5AQHWBHc2+Ljj/2m87DWeRA3FHXqQmMVZLjDHlwfPugQ3ldvwQ+WUiR82CNcfkg5i
 ShXfjqJu+UmuaBuB0Lrex8IQQYU+fP5/zz3QsETvUDiIUVH0HvTuLMxQeF7L2dIvik
 UyeYyqxFt42X4bm+qOkz+bSHNW1HGe7uST4BKYMUuzIEAqjU5QrXCWhD9e0bVEZwMI
 a2qZKYvnvnKwuDOt5V41hk4TBW1bG7fL0TKbe5LmU4cu6IFfevdZSok8N1tO8UnWWZ
 Kx5qnMSa2RdEyTwLUG8of/aVRysKfj3YwowBUog7fGXTu/wnOe7jldjG99630xxTxM
 BEMsEb5TqOcCpCly0EGb5CiCXI+zyvriO7h770MqiSMSkNvHOxLvl/nH3dPz6i3hwT
 KvVSEDRsePcVTWYokxbuYdsg0k093lWhlxj71Nu2AjzKEq8o1jP+3mqVQyf6S9Pisn
 1xUsusyzraI8t1feI5cgrZys=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b58400fcc4so689444a91.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 18:15:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796177752; x=1796782552;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+859t5YRuZuT2XD77fAChClP0JiPVc6KwwM6pVbRCiw=;
 b=h/Zn0C/eO+5irFQHhYoIepQkbaWCc+Z52RSG7GIwc0FX0cMYnA0sXkgG9INcWlve+T
 PFpDswUlTHORaoCZp5AXxMnH+MM8WN39Twd2KwsEsRhrqyiAUTwEDKj9puokRdQ5RP/K
 OtCKxkRvOC/y1cfuLf1LikQw5tz2VyFaKsOEjm05yE+7QHxwiMpSbt4n6A1G4OitZQAX
 gVcXH3SY0Rh1kdXvAhRVfmHHZQQhKPLOluLOUhSBoLmjKHRGXhkf1I2qx4ImeHSJ5SnT
 fbnSJdBzW0cssqGfpTen62IEJIxr7b8PsoHkQW5xabvE7H7N8wL9XWnIj6GKK4bLUEN/
 n9iw==
X-Forwarded-Encrypted: i=1;
 AL+hErHOBaR6rGCbH+LLZyfBD3CbkKYGYC5JDcOwqLkaMa9yeBpdqCQsAACGR8xfGgCAwSDnnvPDzGZSS1QTvip1Hbk=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+Th9lww3cAYTQKyJo5n5vNaLGQjvOcT33OWKpK/UYp5iRZUCWe
 B8IrvumkUCxC41PB4kIolcC7Mn8/u+7LXcIzqgqHnsK6QOAc2ec664ZR2QFjPHHbdEicsIRcdWR
 XwSmJ0smFoBr0t1kc3vA4gRH8b48pfkik2zcLi3QsddjXpgijjQhfb2qqeM4rYm/t0C7LQGV3K+
 DKOvdKCX3sFn0=
X-Gm-Gg: AZFdTZfoHD9n3m7vWhuzrgXCxc2s59P1aYQLy4GwmVA13SwgcQk0gVExH6kvZwYO4X0
 ABMu8orPMgvl8pN2ZGUfG71v5Vi5ply4pWk+iwuOnFMHW1D5kmgizJMHUD2EobL0+ukGcFH7tyT
 s1dUe/N4LVM8WIglwyWcTsr7f0OQnixRePn/ywLipz1hLfmumkUk+HytiXzigYDDDdUF5dN02sv
 fB4/paXauL08SoO1lLxv0J105YO7jlk7zJ3xb4AB39CwJSbCKIFx1TurkOVN6qG7uPCm42e2FZm
 GOkQRz4hZWylE/pzNT8eWShwmJp6qHGNTTteZlZw/r5kI990UoV7Q2c+U3jezrodIrOz1fZNUW5
 5aXNLuO3sLqUyjjmfgM+m7WFfzDIHcDz98SKVJHbQcqVSGWae/38fUFAg46jfaMsRk6tk27Vu9U
 ZReCSXBy2wq7vMCYxfh5S6mDhxNPVi0JcS3dC/JhYc9xgQGOUvFPOxenjQu8tv2pPsrdBP2nUZP
 EzFA9WMJLlMmwMi1e4vVsv1bTvfA7m/PU74f3pR9ZsKUbuL52z3Q5pB0b4c+uzrQ4bHP74uDo3a
 ftVEQpHCmMwzNp0X
X-Received: by 2002:a17:90b:4a48:b0:3b0:9984:18c6 with SMTP id
 98e67ed59e1d1-3b41c907e3bmr60085965a91.3.1796177751670; 
 Tue, 01 Dec 2026 18:15:51 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b0:9984:18c6 with SMTP id
 98e67ed59e1d1-3b41c907e3bmr60085924a91.3.1796177751222; 
 Tue, 01 Dec 2026 18:15:51 -0800 (PST)
Received: from localhost.localdomain
 (2001-b011-2008-63d2-c5f0-dba7-fa38-79b6.dynamic-ip6.hinet.net.
 [2001:b011:2008:63d2:c5f0:dba7:fa38:79b6])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm66935681a91.8.2026.12.01.18.15.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 18:15:50 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
Date: Wed,  2 Dec 2026 10:15:42 +0800
Message-Id: <20261202021543.119996-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 16:19:26 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9]) the link
comes up normally when the cable is connected before boot, but when the
cable is plugged in after the system has booted, link-up is first
reported as "1000 Mbps Half Duplex", the link drops immediately and
comes back as "1000 Mbps Full Duplex", and the port does not get an IP
address by DHCP.

Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c55c..7d50cbe5f249 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{
 		.ident = "Lenovo ThinkPad P14s Gen 5",
 		.matches = {
-- 
2.34.1

