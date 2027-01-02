Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C36606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=X7cQA7yx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j49JNDnB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1878580A76;
	Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dqOnI-9OWjp4; Sat,  2 Jan 2027 14:12:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 612AA8098A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899128;
	b=SdZZgeIpedlgLiA7JjacdgnuT2UJe+kSTLBRaaBwasP6vJxPfEUkgcFnY05rXhYEhX8o
	 /5k63nWYdD/BZiv+vRzORRo+QLtc5vBq6GGyF7SCoU8dnpZUdxXT63vast/2GkMBdy3QY
	 Svz03qda7mKchwRFU/isLJNL++dP8mx3xu/XB/CnzItAPKq13T8gPDl4rWtKLEKCM7Yrj
	 akqkzGMz8tn9gIkQqlE2KZhIhJBVFAgSAFTkNArNcNznuEmVbzhN6D8b+uGRNP5yDKlj6
	 FXRjhVcfTDPV5vU/k7TfVuae4HQ1FwZkkv+3TtkT434xZJGwLfXh2X+F86JMZqS6EqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Subject:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
	b=ioAimquBZYV2UeGSNhLJ6r/LSNMU6nkwDEcY5q3qD1KS/74oMk4eqwy8eU2RZAFVH8Fi
	 37aoufkKQNauGHl7OcNHk6Vr747DYD88gwUcBmH6DI2Zmu4TbYh08kljejMT/Wg6cLwy5
	 U7C00XdQui4/EO4YC0slZh6vvFNid5JGD6w3xJZw329cd2qSiVfInLicjgJx+i2wSQOny
	 E/K8Q/x+l6M5iEhddbcjJ5v7xFasgLTq1kbHh7t97XtshqeUT7Y5ddNGCwcZMPP9wOs5p
	 jWx83+y+R9q9vLfkEyjLtCPKP3fINBWQgfC8fsOJvzub+SJqA5sdCSb9f40MaxYK21Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j49JNDnB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899128;
	bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=X7cQA7yxOLo6MN+JR+93/JsG4WtbN794h3mgV9R41LIwL+LDkup45CvWCO4nYi2r2
	 thG9+Nu81Hm1nr2OxD9K8SinLvV5SjPcdcTp3aS6A9a20A6h91aWs6R2wrWhnKaWjW
	 rojND8wofBewIm6SuGUB6HqfOkGQTSgFUhR6Ik7IZWcVlv6u/9mQRzJwypoIhmSMO1
	 WP9pCss6iOJOwm3VzvN+8qQQqTA6ntk1DMFqH5q2BRMEnVyMqeDEl7X/QfoGhWuwDK
	 AsD4vzN6+uWivAzMdEJN10d5m+YMqyv9yosPMhADq0leaUGqnQfX4tkXLC5qbB0dcP
	 BFJFtR3Lzc3+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 612AA8098A;
	Sat,  2 Jan 2027 14:12:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F246D2
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 04:01:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4544E80BB0
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 04:01:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MQmDmG-ihwgt for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 04:01:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4806380B83
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::732"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com;
 envelope-from=chasefiore@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=j49JNDnB
Received: from mail-qk1-x732.google.com (mail-qk1-x732.google.com
 [IPv6:2607:f8b0:4864:20::732])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4806380B83
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 04:01:05 +0000 (UTC)
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-9525216ba0bso1119548185a.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 01 Jan 2027 20:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798862465; x=1799467265; darn=lists.osuosl.org;
 h=subject:content-transfer-encoding:content-type:mime-version
 :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
 b=j49JNDnBKa+Cyv0ClSp0BjqedBSDFfhGubQA+OB7OQPfnO60FSfm2AaV4diR24RR6f
 iPVrEzJ7cnjLSzloLFn+mcGf1n5CaBIZjK57DzKiwnell4ujIl8YdXutljHFUlegExiY
 ka+qgPvBRzmsltOJbAj/JeMTLpi0ozaSxgZ6owFo8QngRpvwCCvKnPWHrsBzrRJswbyy
 FvzI3RBvR3JJa8FpkF8YjT/pqsXpEn2LPbhQwvvaOOVSEY64lC2eJi1rmmXOdjOE6Gkf
 QhbQcxAPt52kHAgGdnrvOEkZsSQljciiPW4SXcMdwdlRHJumjCYbKLtJmpHRyKgGyDox
 cQZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798862465; x=1799467265;
 h=subject:content-transfer-encoding:content-type:mime-version
 :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
 b=bQTIhuA2ns2SWalPe7gj+VTDeSeYOGZ+/g8D11TEuaGEH8S0cixcQNZSzoGJ7sbgxU
 KV9RvmkHnnFK8C7VGnYysg8m0K/icLcJjVQcwwNj867itdd+Ii5Bcx0iJMHx9inFL/xf
 80oA4HCt+HAppr+7+BGAqbAfoxVSKWsaQkPQNfXtlmtetP2llnyEFw1B1jLe8HMBXAVe
 dkcHSxTu6bb2DMRLrvMBjmSiOurjKZuICAB1LSQhICXr63k8knGUy5m71Dno2TqU/um3
 hSouf8LrvsBILwmVjRsdl5XS9c9H8LRAGY7Ujpcq9upT6rYOKnsLGSNl5y2Y3eeAiX5C
 p9Hw==
X-Forwarded-Encrypted: i=1;
 AL+hErE3EVjJfT6HiyxpAVPWbRG5d70u+TRXoun2We9li8huAbPaX94h3XDtxJzbXn+RS3AmLdqxhe44efGDScEP5C8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEZ+d4wAEd+PmkUGXdSonsvB/7+E21upiQ/17EhydVksZ7qjdUh
 rPlgf/Nn9PC9GGRe3hcKLPzxIHkxZSBVkVB0Tg+yDgVH9/VjKzK42hqS
X-Gm-Gg: AZFdTZeSmT8ltQm7J+KBWzuyU5cb6h3ayWKwR7bR6x80KcRLE3Z+fnePYrrmEWK/Ky8
 s53sDSDVjmiwsILCGysVRQwITvOiX2gIviYKYMK4JLufMxR6Q0/tKVg3ZD1PeEWi6lI5WSZzsfR
 bk465vzX1HU6JdZKhpPM9d+FIuQJRZeK/Hc7Rbkjzcg8y2DE/lISfbQrZBQ66Ao3dv+hLtmElqv
 Hqiut1g9fcA7id0mmNUSEU1mdqHt2KOrETpRJXb0ci5Ppq6v4gQ1meaCebXmk5XJ/y8ugvoSkAY
 VDP6sEF1YKlD1wErZxYl14k6t0Mi6ojQ1NuE4md5EeRTFGVOTfxq9MdyB3YZnk9uTV4jPEEhKdn
 LqyI5HsXDahz3ZdEd/MRjPMXV6rBBDfxblnNu14CYgBdP4qZT6N7g/gkXW2C9DCX71EaGeEOhr/
 n2WL3LAWLkYbsLF8miL+oLoVwKKBXd2qPw2Pblt+TfPFAO3x9Lx5aSPcfWg14rvu6Xo9qOg+RLA
 2M7rD6MS8+UwdUtJj8uhp4HQ6QkpYBKzJ8ZmL7m+kAJxuQ6jH9KLeCTBP4PAbgOcMVIxRIlaFU/
 YPv0lSeLa5T/Z0NxXad5pRpplSrhlwsDhJp2TLWYqJaAeSm43UHwXdGw3D/qzz0=
X-Received: by 2002:a05:620a:2a16:b0:954:4681:7d24 with SMTP id
 af79cd13be357-9562c8c0c51mr5578453285a.40.1798862464633; 
 Fri, 01 Jan 2027 20:01:04 -0800 (PST)
Received: from fedora ([74.72.148.79]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9525d587ff0sm3120294985a.21.2027.01.01.20.01.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 20:01:04 -0800 (PST)
Date: Fri, 01 Jan 2027 23:00:33 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-ID: <20270101230030-igc-extts-00e5c5e0a963@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH iwl-net] igc: fix external timestamps on 32-bit kernels
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igc_tsync_interrupt() converts an external timestamp to nanoseconds with

  event.timestamp = sec * NSEC_PER_SEC + nsec;

sec is a u32 and NSEC_PER_SEC a long. Where long has 32 bits, the product
is cut to 32 bits before it is stored in the 64-bit timestamp, so user
space gets a time between 0 and 4.3 seconds.

Multiply in 64 bits.

Found by reading the code. Not tested on hardware. On i386 the expression
gives 2601504021 for 1800000000 s and 123456789 ns, and with this change
1800000000123456789. Built for i386 and x86_64 with W=1, without warnings;
on x86_64 the generated code does not change.

Fixes: 87938851b6ef ("igc: enable auxiliary PHC functions for the i225")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index b0111a3c7..2a478c7ee 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -5648,7 +5648,7 @@ static void igc_tsync_interrupt(struct igc_adapter *adapter)
 		sec  = rd32(IGC_AUXSTMPH0);
 		event.type = PTP_CLOCK_EXTTS;
 		event.index = 0;
-		event.timestamp = sec * NSEC_PER_SEC + nsec;
+		event.timestamp = (u64)sec * NSEC_PER_SEC + nsec;
 		ptp_clock_event(adapter->ptp_clock, &event);
 	}
 
@@ -5657,7 +5657,7 @@ static void igc_tsync_interrupt(struct igc_adapter *adapter)
 		sec  = rd32(IGC_AUXSTMPH1);
 		event.type = PTP_CLOCK_EXTTS;
 		event.index = 1;
-		event.timestamp = sec * NSEC_PER_SEC + nsec;
+		event.timestamp = (u64)sec * NSEC_PER_SEC + nsec;
 		ptp_clock_event(adapter->ptp_clock, &event);
 	}
 }
-- 
2.98.0
