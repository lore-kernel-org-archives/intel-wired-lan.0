Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5467C606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 14:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6KVQH6Vm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI0XLTvK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19E1180F26;
	Sun,  6 Dec 2026 14:40:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kR5OT_J0XraV; Sun,  6 Dec 2026 14:40:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C0B980F2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796568058;
	b=TlU7agg0AbTzZzTLl1Hgej2yRnS8vHrvFSkEQ0We73cwmCSxKKlnolerIbFa70eAR5dQ
	 cGed/Q2Z0qHO+fT7a4Tk6IoQ8uEDv1ey+OMSmaF7Qsyh69aUAhY1oDFCfJwWCA1JXL7PK
	 tSoXXD49dDHNJDeRdr1LwuDzVvJIpO5O0nW45Efv7mcEPLw92sxXkTx8KA/ovwlPqkzCM
	 H7k6z0TKzIrn4IGZ+NDSNGvUyOpAa15uhtr/KhaIvQ9t5U8ta92MKJgJyLyTz48M9Jnzl
	 7rvKDMfIM/oS39wB0gd/1hF2LKX3WWXkiqKVt2TyTCrmLIB71eLN56j8AcxSEgeR27w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796568058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
	b=QTfIQrrmai3rhl658TiBwsrA3QekJCaeBC3TkGsJ+7GxQmFqWqDKGFttYqj3m4w1JKXw
	 F7wGnU00ap9AUHcIN/hFBPUtD0NYUUNnam/GzpEnh23IMYp9YXmnNPMvvPuG5BEVTa2qi
	 zg2szNzlx5PyyF16HR8LusWk7oXWV1p1n4HYzm285EdjrLdaMMzvuEgIAY27HZRa7xdVr
	 Mm9A6c4lzZBgPrYyVGTwU6/Yn9njORS9WGUnFgPg0v649C20w6o4tBCSyVlNa5azd2i5w
	 s/RKs+cNW02pMQID5xptr36lUPUr9rX6yCCrqQKQHx8canj09rp/c2ZMUTyEL/wIlxQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796568058;
	bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=6KVQH6VmfKgZ6VtzqMgz8t+21i85yS8JYFV3A/pizLBLCSLhOkQQx0BwCRbEu0BZK
	 S/qTXKlnjT/SUEsT2dY1AZdUcGzwczH5k3NA2k7wD5r+tfrsLF+6k5zVviJir4b86w
	 BJjSmd5HzZt3qiR0Umq3YlXIlWaH77ksqiRAPO8FkUArQrFIeV3sWXyWIbZOlglb+Q
	 LMJkT9xI6JWwvTF/xKBIVHnZABggDVJ1jV5guCZUDiGkJQKSiaQv37JsX2C+rGL68H
	 wKXWEKnDOK1Bj6ri5kEo57BG8OYCIQrULgSnAPnaaIGkt9mbzlVu7W22zCua5LYXI3
	 iUcu+nB9/iA1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C0B980F2D;
	Sun,  6 Dec 2026 14:40:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F9E276B
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:40:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 015014006F
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:40:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WSRjZGuTCn7i for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 14:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ED34C40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=pavankumaryalagada@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uI0XLTvK
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ED34C40024
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:40:54 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-387486ad5abso4123549eec.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 06:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796568053; x=1797172853; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
 b=uI0XLTvKaxx+pgdBj9Z8H6Q52xqaS6Vh084Q0v7UgLSvqZ9772/jizWzNmkc/Z44p0
 9p57/hwpCXO/jqt13tT/C3jEsZpQM94yfh9oeCsrHHAf9jMC/v34KryHzcQ+rn6lkGbV
 Dt0Mf6qQ/ySb6evVZZJjs9alSd3Kz7s3vj0BnRNk+FVG2bKTIZXpddX5ZhobbUDUzWKQ
 SfJC/atLNDO5Hgfp+Fpoaq+51cUGj/0iUWDriO4efUmu8W5/kd8cotH+4nhvadyLClSB
 AxBZr+WISyUH2niAJC1OjpPO5gtz7G4b6/ziTa5LGb6EG68AhrMSKCJ2/OD2YDguj4G8
 qE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796568053; x=1797172853;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mcaX+Pkcp3bE1w5HiIV8VhyO+JvOmdZgyee92xrYR8c=;
 b=StH17VewQ6AIdZGQAGnQuMpz4nEvjcD7qYUbETgxK6MlWseSnEH0rOZzYMgQnn1gTX
 ieQq6MvZL064nTMpoRgj9x+Iv0sTnk+hZ9F7Ka+YynDINdXn0YEMKMB3Y7WCNwqh3xKJ
 mTghv/PwHpQM/GRQ/yxAwxkApk2OhsnV5LuzLHmWS8FfF67bp4tmSxH31EEUgYnIpsKV
 fdEafghyEDGKtKXxoQaS0FPjcS3FOB9vcyf+sO/GGYzVDCYj86WydhNFaFAdesLXug/g
 fPkhkykhF+3GuWu/4OpChX3/GkrDsJScDMX3zRGqG58rIosKxS/8gDMEAaNxMK6/5bG0
 TNrg==
X-Forwarded-Encrypted: i=1;
 AL+hErHLVYLcKpXcMrCw3AGTvpU1i0G1dLEbcx9cRK6zJL32Vt9jk/iNHT2IFZXYQSDTCKyeL0P5+ofAj03qWR1uO0w=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHgOFf7QEGWeJCq2TDwMwJvj2UMg0qxvKDi7cyUF9BjKRH+3TaK
 qel5GgSq6XfQtwDcxgaehzuaIFF1CvuYr9L2zi0n/D+81RMqbc7IyNAr
X-Gm-Gg: AZFdTZeQ/RWBlttsKQn7Y/uNgiiTPwD39aXZ95vTUcQkfbAcRk3BBT1OYu6LdAEtaB/
 mBD2BucgR+Mrx9C447guTSzZaLDYwF8ZrEz88Ua3xtyl+2SQ8jc5xlnkKFbzvmRaNJGXjUo92Cz
 ileOobzMUE0zp0As+wxydptwg21UoRvUrlix4O86Hh/ij9IwdX7cUSGTByh02pCipqIFzSuPm5v
 X/wmkDX+FouKUOoslbRXplMjVvV7trp29avB9cYM2ev1XYIFgO34Q5qPdM6xfAhehfmw3vhXgKU
 AVispPnRPRyDpQUojeBscgmdzp3cNN5jwZhMh2ZIRm3IXadrlOr1MtNkZgmbIrXtv2Sdf/E01Xt
 zICAJYE0cnxAZHbOi10Q3dJsRukxNByhGjiLXVt7cQrXNPh6RiFIxkHg8/MXi33Qu11fV/Vdfot
 cnCkwW/Y8NIflu6GCi6yA2rYZB082OsTYN+SzkdbVnp+XnveUt6buVEat+9XQRtS1U9c+8V3p2y
 pFo18TTGGdgH6IrkVTiKdUU9jM7YOQu14w2EnPZood5BGPowsnG+l0PbKxazuoGKOxhz3m+2uBF
 mzHB2KTaBqYXR40uzu+QhH2t+uSymazg3I9lMA==
X-Received: by 2002:a05:7301:10c7:b0:387:4c27:ccf4 with SMTP id
 5a478bee46e88-38751fe211cmr10658589eec.4.1796568053361; 
 Sun, 06 Dec 2026 06:40:53 -0800 (PST)
Received: from user.. ([2405:201:c052:b08b:98e7:3869:1e42:af48])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bcc82sm34992750eec.14.2026.12.06.06.40.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:40:52 -0800 (PST)
From: pavankumaryalagada@gmail.com
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com, kohei@enjuk.jp,
 aleksandr.loktionov@intel.com,
 Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
Subject: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM access
Date: Sun,  6 Dec 2026 20:10:38 +0530
Message-ID: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
X-Mailer: git-send-email 2.43.0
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>

When reading the EEPROM address length, e100_eeprom_read() can return
an invalid length. This value is then used as a shift count when
calculating eeprom_wc, resulting in a shift-out-of-bounds UBSAN warning.

Validate addr_len after reading it from the EEPROM in both
e100_eeprom_load() and e100_eeprom_save(), accepting only the supported
6-bit and 8-bit address lengths and returning -EIO otherwise. Also,
check that addr_len remains unchanged during EEPROM loading.

Reported-by: syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e0abb1d45ac291ebebeb
Signed-off-by: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
---
v5:
- Validate addr_len against supported 6-bit and 8-bit EEPROM sizes.
- Check that addr_len remains unchanged during EEPROM loading.
- Address issues raised in Sashiko review.

v4:
 - Squash the v1-v3 changes into a single standalone patch.
 - Prevent addr_len underflow during EEPROM probing.
 - Validate addr_len in e100_eeprom_load() and e100_eeprom_save().
 - Use BIT() and cast the result to u16 for eeprom_wc.
 - Target iwl-next as requested by Tony Nguyen.

v3: https://lore.kernel.org/all/20260816113754.22900-1-pavankumaryalagada@gmail.com/T/

v2: https://lore.kernel.org/all/20260810083355.21631-1-pavankumaryalagada@gmail.com/T/

v1: https://lore.kernel.org/all/20260807145626.52692-1-pavankumaryalagada@gmail.com/T/
---
 drivers/net/ethernet/intel/e100.c | 44 +++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
index 29960762e64a..1f7578fa402f 100644
--- a/drivers/net/ethernet/intel/e100.c
+++ b/drivers/net/ethernet/intel/e100.c
@@ -744,7 +744,14 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
 		 * complete address.  Use this to adjust addr_len. */
 		ctrl = ioread8(&nic->csr->eeprom_ctrl_lo);
 		if (!(ctrl & eedo) && i > 16) {
-			*addr_len -= (i - 16);
+			u16 len = i - 16;
+
+			if (len > *addr_len) {
+				*addr_len = 0;
+				break;
+			}
+
+			*addr_len -= len;
 			i = 17;
 		}
 
@@ -761,14 +768,33 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
 /* Load entire EEPROM image into driver cache and validate checksum */
 static int e100_eeprom_load(struct nic *nic)
 {
-	u16 addr, addr_len = 8, checksum = 0;
+	u16 addr, addr_len = 8, eeprom_addr_len, checksum = 0;
 
 	/* Try reading with an 8-bit addr len to discover actual addr len */
 	e100_eeprom_read(nic, &addr_len, 0);
-	nic->eeprom_wc = 1 << addr_len;
+
+	if (addr_len != 6 && addr_len != 8) {
+		netif_err(nic, probe, nic->netdev,
+			  "Invalid EEPROM address length %u\n", addr_len);
+		return -EIO;
+	}
+
+	eeprom_addr_len = addr_len;
+	nic->eeprom_wc = (u16)BIT(addr_len);
 
 	for (addr = 0; addr < nic->eeprom_wc; addr++) {
-		nic->eeprom[addr] = e100_eeprom_read(nic, &addr_len, addr);
+		__le16 data;
+
+		data = e100_eeprom_read(nic, &addr_len, addr);
+
+		if (addr_len != eeprom_addr_len) {
+			netif_err(nic, probe, nic->netdev,
+				  "Invalid EEPROM address length %u (expected %u)\n",
+				  addr_len, eeprom_addr_len);
+			return -EIO;
+		}
+
+		nic->eeprom[addr] = data;
 		if (addr < nic->eeprom_wc - 1)
 			checksum += le16_to_cpu(nic->eeprom[addr]);
 	}
@@ -791,7 +817,15 @@ static int e100_eeprom_save(struct nic *nic, u16 start, u16 count)
 
 	/* Try reading with an 8-bit addr len to discover actual addr len */
 	e100_eeprom_read(nic, &addr_len, 0);
-	nic->eeprom_wc = 1 << addr_len;
+
+	if (addr_len != 6 && addr_len != 8) {
+		netif_err(nic, hw, nic->netdev,
+			  "Invalid EEPROM address length %u\n",
+			  addr_len);
+		return -EIO;
+	}
+
+	nic->eeprom_wc = (u16)BIT(addr_len);
 
 	if (start + count >= nic->eeprom_wc)
 		return -EINVAL;
-- 
2.43.0

