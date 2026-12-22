Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD016606A336
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nR1b1q07
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9658D60902;
	Tue, 22 Dec 2026 13:45:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Err1AdskyrE; Tue, 22 Dec 2026 13:45:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 36C82608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947153;
	b=r9jaT1yOMJWCJG/rYxG6J2eENmYxsp/e5YdRkdIViaSofBU2WEclpRtj6C6S/YWe1Gzb
	 g25oVOdc1LpuJ8u4p2wnq82TBfv92BD52RGktCm//pXAzhrk6g3usW1IBFJ7gTf9WOxu5
	 W9yErsaccyegMLwPdLUhixfa5i5QZ64ROIgZuIx/pO6LMpLyODaXxPrgVDcswPx2Q+XXo
	 w+id/TiO936zEB/T0/ZQ3/MnzxINJXC08SUGdgaxT9Py2kacNbJTcSNQiN+L1V1vOoFip
	 CeZUkTBiPz02zSzARDaFIQPnVVpGpTOO3qPk4qS33WdBPwpXwwDEzoZgnROf+0XbydQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6DBjvOgBdfVGfNPdyVquMJU1s8nLu1ZpT4fwKazjSA8=;
	b=HXCAxXs3IlryBCoXZ4/VNbQbYl9wa9oSi4geho9K20ASVjp0HjuR7HQKUIWadniiQN5t
	 gNv8VDH+SOb100GemUy1oEGWqLEoRAEBj8kFJvidoGytkmTS6dxQbyQMTxl9rdy8ZrGoQ
	 dMtY0joB8hAHx6islrBZEU+xrN9phl+6aJslivyuEJvQFnNuEW05IrEcXTbgGrGkfbCnk
	 kusuwr9TvOgmywFZQtKhdWlsL1eJc2ZZb6ie4ELUZ7t4Fx94u3xQ4CMEB8A8IN92h9qIh
	 l87nPBATsmRzUDlIs1qGx8BWXqwjPLM74yoI/H6Ngd7evjjSjh7PXlvOb4hRPrxo/8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797947153;
	bh=6DBjvOgBdfVGfNPdyVquMJU1s8nLu1ZpT4fwKazjSA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nR1b1q07BOsKEtTArNC28WHgIXA8yCd0c5J4dn0gIqMgDTpfXGbiih3R4B0RaKYYg
	 1G9ooBe20EvikpVAzYVTir+xK7vkFRGuhU79Vr7u4LmbMho1+WFQwgFeDlo9N2L5MD
	 UP6f91DDpV3eZ+JsOO7q93HHxYLa4HTWvHwjj2/Q9e5ZEqzLF6LM11AMJ8PUN3b5lE
	 J26fSbRd3v4nUqCkLaeWqfVey7wSSiBDHRTQYXTEwlz1ABmU/pr1g8GU46NCpCDeoq
	 EgMMx5ihuDW+aRPe0Fuq5zCqW6SKy/R5+0FzH+QTqmTotTQS7w06TtBWv1TD/WCrSc
	 cxmPON1hY8C0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36C82608D2;
	Tue, 22 Dec 2026 13:45:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 98222D3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 02:57:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7ECE96072A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 02:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b5eZlJaFWH2L for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 02:57:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0C0C60727
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=159.226.251.25
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=159.226.251.25;
 helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0C0C60727
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 02:57:38 +0000 (UTC)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S5;
 Tue, 22 Dec 2026 10:57:32 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in
 ice_is_arfs_using_perfect_flow()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
In-Reply-To: <sashiko-outbox-281782@kernel.org>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
 <sashiko-outbox-281782@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowADXN0EZ5ylr3nmSAA--.12527S5
X-Coremail-Antispam: 1UD129KBjvJXoW7uw4fJF18Zr45Aw4xJF15CFg_yoW8XFy3pF
 WDGF10yF4kJr1YgaykXa15ZrW5Gayqka45u345Was3Zw4UKrWxAa10kr1UKry8JryrXF1I
 yrWUu3yxuF98AFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
 64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
 CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
 1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
 xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
 jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
 AKxVWUAVWUtwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
 Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
 AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
 cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
 IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
 Ja73UjIFyTuYvjxUImiiUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Mailman-Approved-At: Tue, 22 Dec 2026 13:45:50 +0000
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The earlier patch proposed replacing smp_mb__before_atomic() with
smp_rmb() in ice_is_arfs_using_perfect_flow(). On closer inspection,
ice_arfs_update_active_fltr_cntrs() updates those counters with plain
atomic_inc() and atomic_dec() without any paired write barrier, and
ice_is_arfs_using_perfect_flow() only reads a single counter through the
address-dependent vsi->arfs_fltr_cntrs pointer.

Because atomic_read() is not an atomic RMW operation, the existing
smp_mb__before_atomic() is a no-op on weakly ordered architectures, and
replacing it with smp_rmb() would add an unpaired hardware barrier.
Remove the barrier and its misleading comment instead.

Found by static analysis and manual code review. This is a cleanup only
and was not tested on real hardware.

Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Remove smp_mb__before_atomic() instead of replacing with smp_rmb().
- Fix function name in subject and target net-next as cleanup.

diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
--- a/drivers/net/ethernet/intel/ice/ice_arfs.c
+++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
@@ -34,8 +34,6 @@
 
 	arfs_fltr_cntrs = vsi->arfs_fltr_cntrs;
 
-	/* active counters can be updated by multiple CPUs */
-	smp_mb__before_atomic();
 	switch (flow_type) {
 	case ICE_FLTR_PTYPE_NONF_IPV4_UDP:
 		return atomic_read(&arfs_fltr_cntrs->active_udpv4_cnt) > 0;

