Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56199606A332
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 21:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sOqbgmei;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZysSMMZd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D64A460B36;
	Wed, 16 Dec 2026 21:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JojAjlHs-Kie; Wed, 16 Dec 2026 21:46:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1F3760B53
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457590;
	b=Cw2wlkzMXlDZu7mNhgaYaTgWmNsCkrLtPjEc0bh+kMN1hN8/lXyr/QDPAOA0AfawkfQq
	 7AmH310Er+rSffzIfJq24xshzK0QrSJQs4QlZPhvxNgpBxGHXzq29Fxz5Ef9F3ZvBAazi
	 aFs8xCxwtsDIY1XWkCPXGQq6W9tmiUECagOTy14L1ZlsDIkqKg1EduUJgLCh60MSAoN6j
	 l1MjyU3LrTMhpwhVVH3vQTQI/mBV23TY8fGuFGyXU2BLREuv403g/PCKxwR/EarRCT3w8
	 HUORhJcTUmdYJun3DllIZ/wRoEHCjexW14RiZNj8wabUeR9Vzd4EAIvxfh80Lv00Szg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457590;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=9Di3HzeZMOs8cW23QIQgIwZxCHmxUcssj3f/WjfACYI=;
	b=OItsPuFR0ZZgVS9QAHBQWZSsAGML89TM4sO7wlgkChQih/uv0szAe1S5sSolGCeAGvpo
	 lcYu5mrSUZ3YRecX2BJd5AWM6dnEqus91zMKXx1qddoo650Lbz/xqxFb8lDPp1p8aSrrl
	 h/fVSfcW/1wAOuq3pLlzO1kLxLe+CxM3s/AUuWhtzcaJPi3f8M+ATkuqzYldcyhkD88Cl
	 rFym3ffd1I8/ozGenV8EHwBOkRMLjrrTVFZfGfptbcluKNEeUkuqi0u6gbWSltJO79eXs
	 MGW9i3KRbB6IZD5x8sAQqXQMoJguj5nGwqIdVyOPGQWeEMaFe9UquDO6qJtd5TmKBvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797457590;
	bh=9Di3HzeZMOs8cW23QIQgIwZxCHmxUcssj3f/WjfACYI=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=sOqbgmeiPaad6Gy8QxVRMYNFbMVU+LS2CZUqH4ko/NNKeyrqKsSKGQNCVxqp8ITZe
	 h0JOtMTUSIhPTqLDotMi+Ep4VU03HukGGrc88oK494YytumB2hC0vVUP4MsVpjHCrN
	 +1ofAK8RSPLz2/5BOeBRYNeJczpETkOuCrDXAr0bk7uGdiVg4UAwjBnOqM6yy4RzdZ
	 0X+BQFzWr9S8M+uazH9I/An459OaCTta3sKcRZOmeNKlCFX6jVSh9gJii3RAs7Iyw5
	 HTju0IUdNTeOM7auHiajVOVnTHGgAjZo7h3/WMRFUvef/C+mEesnDMc3yjY3WgEkqC
	 hkqeohJRbNmxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1F3760B53;
	Wed, 16 Dec 2026 21:46:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CB7AF372
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:45:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BCB954068F
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:45:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h2E5u7yZf_qv for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 21:45:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CD3594042B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+gaohan.iscas.ac.cn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ZysSMMZd
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CD3594042B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 21:45:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 60B3443DCB;
 Wed, 16 Dec 2026 21:45:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BAFE81F00936;
 Wed, 16 Dec 2026 21:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797457518;
 bh=9Di3HzeZMOs8cW23QIQgIwZxCHmxUcssj3f/WjfACYI=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=ZysSMMZdJg7DE0M7pfJhLHayns2GyTdw4h18564cGSSA5MfllGrLHidKJWMKRoGQD
 jhPpgesfXF6KFY8xXBke7G2MDBxjxusT7eT5Pb85cmkmwLBFZ7Hi2EmSPORmhjIZp3
 AeFx1k4JMjg1YQbL5g1mIK2XOaiyT6Dyhin7QQXERaf+DpGeihiSSBeTvIMWXZqY7E
 dNXVgKWIjDcjhWdVuH5K+m95JF3nCwAGg7rOXaWCXofREC5sBe3Wa2w8bpviEgez/9
 Bb1JHqiR+8oZJ3C5uCN9cLngc1LBYCAYXh4aB1ek3+ewsUpAwT1I1ChycBqMU2zi4a
 nXTwGB5WtWfVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1619F54938;
 Wed, 16 Dec 2026 21:45:17 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Thu, 17 Dec 2026 05:45:11 +0800
Subject: [PATCH iwl-net] ixgbe: don't check FWSM.FW_VAL on X520-T2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ixgbe-fwsm-v1-1-b73c4a5096c9@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAGYGI2sC/x3MQQ5AMBBA0avIrE2iowhXEQt0yiSUtIJE3F1j+
 Rb/PxDYCwdokgc8nxJkcxEqTWCcezcxiokGyqhUpCocNMo9DYz2CivWRhvqiyyvK4LY7J6t3P+
 vBbkWdHxA974fFpmNx2gAAAA=
X-Change-ID: 20261217-b4-ixgbe-fwsm-9d4d2a503972
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Sebastian Basierski <sebastianx.basierski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797457516; l=2102;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=n/pkV9TPQEp7rSGdEl2oAewwvcYjwxje7e6iaaqcJsA=;
 b=H3HPIJrivQMekCAYqykI4Za4bOUV7/SjpkJV+qyGzpgQcDiWAsp8GuToDQVx+FZWpu3E6auPz
 ASgIy3yt/Z9A61FYV4uSgVI+WqtTRCPF6wjCREAPvJC4iA9sQctVtDb
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 21:46:28 +0000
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
Reply-To: gaohan@iscas.ac.cn
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Han Gao <gaohan@iscas.ac.cn>

The X520-T2 (device ID 0x151c) has no manageability firmware. FWSM
reads 0x00000000, so ixgbe_check_fw_error() warns from the service task
about every two seconds per port:

  ixgbe 0000:03:00.0: Warning firmware error detected FWSM: 0x00000000

Skip the FW_VAL check for this device ID, as already done for E610.

Tested on X520-T2 E10G42BT, PBA E95990-004, subsystem 8086:a02c.

Fixes: 59dd45d550c5 ("ixgbe: firmware recovery mode")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=207555
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee1312499f28c2f3c24fcff9a1e66e0d..d4c8cbde2257242ec75aee431666e7038d9deccc 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -8610,15 +8610,21 @@ static int ixgbe_check_fw_api_mismatch(struct ixgbe_adapter *adapter)
 static bool ixgbe_check_fw_error(struct ixgbe_adapter *adapter)
 {
 	struct ixgbe_hw *hw = &adapter->hw;
+	bool check_fw_val;
 	u32 fwsm;
 	int err;
 
 	/* read fwsm.ext_err_ind register and log errors */
 	fwsm = IXGBE_READ_REG(hw, IXGBE_FWSM(hw));
 
-	/* skip if E610's FW is reloading, warning in that case may be misleading */
+	/* E610 FW clears FW_VAL while it reloads. The X520-T2 has no
+	 * manageability firmware to set FW_VAL.
+	 */
+	check_fw_val = hw->mac.type != ixgbe_mac_e610 &&
+		       hw->device_id != IXGBE_DEV_ID_82599_T3_LOM;
+
 	if (fwsm & IXGBE_FWSM_EXT_ERR_IND_MASK ||
-	    (!(fwsm & IXGBE_FWSM_FW_VAL_BIT) && !(hw->mac.type == ixgbe_mac_e610)))
+	    (check_fw_val && !(fwsm & IXGBE_FWSM_FW_VAL_BIT)))
 		e_dev_warn("Warning firmware error detected FWSM: 0x%08X\n",
 			   fwsm);
 

---
base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
change-id: 20261217-b4-ixgbe-fwsm-9d4d2a503972

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


