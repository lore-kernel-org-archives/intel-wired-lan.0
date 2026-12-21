Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AEA606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wItbhywp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 491724055F;
	Mon, 21 Dec 2026 14:03:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ph1CZVtT5Yp; Mon, 21 Dec 2026 14:02:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A12A940585
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861779;
	b=lESIa+hOtIyQh462icTMIW85YY8iio746yGm3KXoSyrhvWXsLh0a5LZ0isErGdyvzDm1
	 IcDUumKQV+jBidRpij7+88tEcvhX2z1PO4gxRKAxyKINRu1TbP7RQV8NpiKtVI0jruNEE
	 Gqtm5TZ5og1y9JwZgM7dMx2Xa4jMgEvsSOzOIWNFKAtV/oK0Q2mMXc5isXpNBOlHQWazh
	 Sr2cWXk/KxQKk8UzGQvvYC/KL19ee45oITQ1kEdtMmnMP9vnefbvOHCjCWxgu1yo2xIi5
	 GzmR1ruxWiV0m5LoaUiK0SPlkRMxJtZKrCxR+Ad5l8q2PV9BTjYpmMBNcUh41XZNENA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GudUWf8qSW04tlWNbM/17wlxm0xgNCQ277uSqkakWBA=;
	b=i3Vpn7J5qjX/FPS2DAp/gE9+0UnPrldB2Ab69N5MfTPKsvHlwGKCdvfrUkWtL+xEzCwU
	 ZovVqYWCgZGm6lhLxPUkXAQKaP7zlICIOcQTz55RNBZwnf5AHt6riWWQY7TKKCCS3lkR4
	 +8wVaQpeBiDYAJaTVfj6Iqp/hciPdjIx5W5xtu/eJMLlYUSaUvy+B3dBwzjIm/WSdjF1R
	 SbrdlFUg9rZxHaOJwGqUFdKVP/I9ml0eWUxT/ukYN/cFi+EpOTR04piDsINiMShQjSmVO
	 FwrM2xBuG8hyCXdE60RCH58kuqaRtQP5+4woLBASazOtP/15AS00R1w6S6iuBRiW3Ww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861779;
	bh=GudUWf8qSW04tlWNbM/17wlxm0xgNCQ277uSqkakWBA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wItbhywpAwhUAn8OjdGz4x5Iuqbl4tcldPjHPw4gQaZD4uiLmsc1QMEFyRWk/qAQw
	 yV0vKkdG3sK+FqFrpcmlNAHLGxrH3b7iI+gY4dxF4E3Y+Vy/aPtgLshTnuHRm7Otl1
	 /St0nFGxbeSnpWnzGRE7OEGA/Yuxtr7LI/2jhc2NkLcBdBRIPeJR0krNtzbH1amnIF
	 aslV9Ulb3vepaUX5IyYNiTCmeGtufg8RCBUOzc9oA1tSFjXjBITRzAn1CsVxcusDtz
	 Z1HDF8lK5tPwH3GKYnKBad+W7vR0Ay4MNKVTdv5NUNDSkaqmp+U1UeqEBf+zyMbebf
	 KarxQ3iTSFjqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A12A940585;
	Mon, 21 Dec 2026 14:02:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D5889DF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 05:17:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 02985405CF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 05:17:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wnu9hhiD2pzF for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 05:17:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BAA8405CE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=159.226.251.25
X-Greylist: delayed 337 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 21 Dec 2026 05:17:55 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=159.226.251.25;
 helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5BAA8405CE
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 05:17:54 +0000 (UTC)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S5;
 Mon, 21 Dec 2026 13:12:14 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org
Subject: [PATCH] ice: replace smp_mb__before_atomic() with smp_rmb() in
 ice_is_arfs_active()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowAAHLUYmtShr6Z6BAA--.2313S5
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW7Cw4kZw17JFy7JF4ruFg_yoW8WF4xpF
 4ktFyv9rsYgw4Ygas5Xa15ZFW5Zayqy34a934rAr1fZw4qyFWUAa10kFyUJrykJry5tFn2
 yr4UuryxCFs8Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPqb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
 64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
 CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280
 aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
 vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj
 6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkIec
 xEwVAFwVW8WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
 F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw
 1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7Cj
 xVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
 WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x
 07jzOJ5UUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace `smp_mb__before_atomic()` with `smp_rmb()` in `drivers/net/ethernet/intel/ice/ice_arfs.c` because `atomic_read()` is not an atomic RMW operation.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/net/ethernet/intel/ice/ice_arfs.c:38`

```c
	if (!vsi)
		return false;

	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;

	/* active counters can be updated by multiple CPUs */
	smp_mb__before_atomic();
	switch (flow_type) {
	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;
	case ICE_FLTR_PTYPE_NONF_IPV6_UDP:
		return atomic_read(&arfs_fltr_cntrs->active_udpv6_cnt) > 0;
	case ICE_FLTR_PTYPE_NONF_IPV4_TCP:
```

Analysis:
LKMM violation in `drivers/net/ethernet/intel/ice/ice_arfs.c:38` (`smp_mb__before_atomic()` before `atomic_read()`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
--- a/drivers/net/ethernet/intel/ice/ice_arfs.c
+++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
@@ -35,7 +35,7 @@
 	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;
 
 	/* active counters can be updated by multiple CPUs */
-	smp_mb__before_atomic();
+	smp_rmb();
 	switch (flow_type) {
 	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
 		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;

