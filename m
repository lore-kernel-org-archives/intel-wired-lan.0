Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CB9606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6o4v6YX5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsLPmBjo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47CE860606;
	Sat,  2 Jan 2027 14:12:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ErhXy3xnsl1o; Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A3EF060626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899119;
	b=rh78X7Q2ezbfagbNXlLG6dvrrAJ3pD/QUzaUL3rRlKsRmqgnNBPYpjd4IMyDAecdLLMY
	 7EYjUrhgQLqWKm7sSoOW21nmf00nAw3GylOrHPcNuQ5mSRvJhnXfEXCB77k9azIFcA54M
	 zLdiIB6FC+YTubtpkmxfON/iSOfRFFs3lVdMGQbl+UjD7a/tl2+Szk8OLiyGLQnVt+0UM
	 UuAQO8/UzrkSqZEMjxE10ZSvkPU/M91pYzoa2xhGOH2TxIJLlAZwKToZ2SqZqGrwwrF16
	 RvauCKDiDek/6KZ3WxcFbbAOHAV0zlbd4VpHgmqRqC8sJDkwvgxuq7KO7qMhQ4ev8Bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
	b=LXlXglBePlGWQmj02mkcNH7BOlyBLJETX5+LBk+UCdl2QYo/xy+QD9X+gBIld5jOqxnP
	 ndp31BKpBWopTbL3Q1CMqZW7U8PIRglvyzs0co7/VC1RAwOxORhnfZSMFNZ3HlqABpv/+
	 GQ6S4+EaKI5PyaBYDN5//ne8XWrCVOpzWpKg4ORN8KN0g3nxJPONJlfCkR+F90uBacGIz
	 C18Q7x9A6rNUU61hTrK4jEUuscApxdKcFD98u7V8QJhEz4aqP5ACv5c9tJt4DWn6acsOB
	 Fg106YoyBTOYnBCTo2hkX6AtrarW0UasxqUt6+r/P14uV0fVZuWyjjWP61Zaw3ZzmVw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899119;
	bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=6o4v6YX5BYriVPY1HpnB2rTLxVxx7dllUA5cT6sF3QrtdM5zUa+SXYNJIb07vwSvg
	 9KySaphHafn4YdG7q01PDiSCKESX+ODuneXoIDtoRdsxHkpQy9MdEB7NoWp89DAEet
	 Ui2ONf3Y7qN8URubanbpQ41XikK3IfuQF7jdHiBenmOuLoEAkXBcYK7tz/6T3ZCfGI
	 Ei2wUIZaPOM9wTBrPgCGyli8XOUUvkm9djkm95nX65J6U6nrRYdjh5Vx+d7fhGpU4O
	 VSbmRM4z4xkyQ8mRfM5sMuW4czAJwetJFY90WaHs+rVDWu16oUuX1GtR/GFUxLnPyX
	 Hty9rGOp0qReA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3EF060626;
	Sat,  2 Jan 2027 14:11:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C88A876B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 01:53:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A64ED402A9
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 01:53:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t68v7Zf5KnCL for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 01:53:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A71004007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12d; helo=mail-yx1-xb12d.google.com;
 envelope-from=foureight84@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=FsLPmBjo
Received: from mail-yx1-xb12d.google.com (mail-yx1-xb12d.google.com
 [IPv6:2607:f8b0:4864:20::b12d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A71004007C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 01:53:35 +0000 (UTC)
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-6820c83584cso7155903d50.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 17:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798768414; x=1799373214; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
 b=FsLPmBjoVm/YXQnVqqY4G9DDJi5osT5ytqMwiObzcsKvK12WvXeoClprKGOZN9uBSJ
 crCBRjhKStO/TMzhQCcFOX2K3pTFOQ7b2xICyk4XQW63sIuWR6IPaoh4t7/a4ASSNt+J
 Zm1iDq/foq/AY4inTxiRgRDo/xer6fLcMZP/fNqf6uyhRGb4wylyv8XW22xtpeMOGy08
 L1cSo+seLB/6xAd3D+m9mUoiekpesdeJlKprBrgSE3/+AXSleUJqyhCRF04a1ntbxHmg
 T5dwV4FSozpY6A20Zv6kQ1IpcEnIlXwQKfc0PDJKwg+B+7PYqVNCHQOJmi4APux327+g
 D2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798768414; x=1799373214;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9U9QYk7dE91IlMuhIaMUtQGl6yviyyMUhjCEAkcteq8=;
 b=dkHoI7o0H8O7jIhKDkXQm03oXUg/v8X25jSFUi7XQ6XKZKgFtqBZ5UcdBt6uXCRhFd
 rdUIi5vH2lhVoKJcWxxNvD6wuZYN7dUaer5HkvH7Fna8uRgjJAf2gPmTNFgbT10APouL
 dk0Kcpd5U5vXKh0JZYnAi2/cRDMsDrIFeRZXdTwLzoyyHNMTGMaczq8HbAO7zCGO7/NJ
 OhW2t3d1fvfrtBvkGmmaxoGb9eSYo40TRCvwWa4fdkHSKYTzXnsbtxAZUupDzC89ae//
 6KJoP2s51b/CUppvwUJ3M5o918LX0BX0k8+CxAxq46pE0CNYpqAjCy2hbeT5bWeEygjE
 y4sg==
X-Gm-Message-State: AB4q+uEbD7/dYz41HeeQWi1wLZn6NtnUmZKk85DLVFCTz7+aPkhU68fW
 vo01JYK1HgRdcplBlRGi2GZJnAmdUqPI0+O576l/1B8GR+z9Thda9uy4OQo3wemEjj7hP6gICmB
 5RwHiJ+FGzqE9Kk4VyOVkcnY+VD0lN+IWsBY+R2c=
X-Gm-Gg: AZFdTZeY+f8cCiJ+VSC16zS7FjQRa7UgUCYVM01HQnFUHmqnOPZJj2qw1Gk385kEm0X
 ufLw5PWguVeqZkD9jAFRPtnZJ6RWrWVyY0I5bcQuRrd72N0SIXa8tprEcP/KH3llz7DYjtO/plS
 2ZS/IoyhBCg31zU8Ebx48yucvKMaFEyAS6x45RFwGaDYB5vdswvOL6DzfV6U8FT+9m2qmGaRTDx
 gg9zfMtbfDQTOg6JTY/sqYPojgyM2H+u+CvCtICFwBeySpHXCcOn0DvceUfCHEpkEVD+8iDh9Zk
 5GkF9mfMBVHjIQ6h45ZbH98dvNCTE2WHhFiWbqajWqeAqrms6ihC7ASUg88rmO0Zq4plSQoNx3/
 2VnhASerRXIky46/rv1IZp4YY6wH40N901iN47OuNecxYIm9LJsUI/04tstz1Lkd6ov898YbBmQ
 N5K+eSUwPc5NQQ8xBhtE7m956bh5QlWGj1T1IlgKTGk9ICyAOBEcmKOQZ3l1p3xtWxN3ENgT+FO
 7o=
X-Received: by 2002:a05:690e:4012:b0:681:f2a6:bd6d with SMTP id
 956f58d0204a3-6820eb922c3mr6204526d50.139.1798768413894; Thu, 31 Dec 2026
 17:53:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Khoa Truong <foureight84@gmail.com>
Date: Thu, 31 Dec 2026 17:53:21 -0800
X-Gm-Features: Aa3M54rFCVnwJBIS3QNjD1DKDzDybdKXi8dGNr5MNlBXNM8oAdnk_-ufiIJ7Y0c
Message-ID: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
Subject: igb: I350 with MAS never links with a copper SFP, resets in a loop
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Content-Type: multipart/mixed; boundary="00000000000057fd7d0663f86850"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000057fd7d0663f86850
Content-Type: text/plain; charset="UTF-8"

Hi,

I have a Cisco ENCS 5400 with an I350 (8086:1522). Two of its ports
have both an RJ45 jack and an SFP cage, and media auto sense (MAS) is
turned on in the NVM.

If a copper SFP is in the cage during startup, the port never links.
It resets more than once a second and the log fills up with this:

  igb 0000:02:00.1 nic3: MAS: changing media to fiber/serdes
  igb 0000:02:00.1 nic3: Reset adapter

It happened on 2 out of 2 cold boots. Setting the link down and up
doesn't help. Plugging the SFP in again while the system is running
usually works. The RJ45 jack on the same port stays dead until the SFP
is removed.

Kernel: 7.0.14-15-pve (Proxmox). The code is the same in mainline.
SFP: FS SFP-GB-GE-T (1000BASE-T)

You may be able to reproduce it without a reboot: leave the SFP in,
unbind and bind the port in /sys/bus/pci/drivers/igb, then bring it
up. One of my early test builds looped that way, but I didn't try it
with the stock driver.

What I think is going on:

1. The driver reads the SFP, sees 1000BASE-T, and sets the media type
to copper with SGMII.
2. igb_check_swap_media() sees copper and takes it for the internal
PHY, so it swaps to fiber/serdes and resets.
3. The reset reads the same SFP, sets copper again, and it starts over.

Stopping the swap isn't enough. igb_watchdog_task() also forces the
link down when the media is copper and MAS is on, so the port stays
down even when the PHY has a link.

The attached patch skips both for a plugged copper SFP. If the signal
is gone for a few checks it still swaps, allowing the RJ45 jack to
work again after the SFP is pulled.

It looks like this started on the I350 with fb2308ba16bf ("igb: Enable
media autosense for the i350."). That's based on reading the code, I
didn't bisect it.

Tested on 7.0.14-15-pve:

- Copper SFP: links on 3 of 3 driver reloads and on a cold boot. An
earlier version, without the copper_tries reset in the watchdog,
linked on 6 of 6 reloads on the other port. 20,500 pings, no loss.
- Fiber SFP and RJ45 jack: both still work.
- Pulling the copper SFP: the RJ45 jack takes over.

Not tested: a mainline build, an 82580, or any other copper SFP.

I used Claude to trace the problem, write the patch and help with this
report. The tests were run on my own hardware. The patch has no
sign-off, so please treat it as a starting point.

I still have the hardware and can test other fixes.

Thanks,
Khoa

--00000000000057fd7d0663f86850
Content-Type: application/octet-stream; name="igb-copper-sfp.patch"
Content-Disposition: attachment; filename="igb-copper-sfp.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mycbxqq70>
X-Attachment-Id: f_mycbxqq70

IGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfbWFpbi5jIHwgMjcgKysrKysrKysr
KysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKSwgMiBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2Iv
aWdiX21haW4uYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfbWFpbi5jCmlu
ZGV4IGIyZWZhMGEuLjEzZjdlMTAgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2lu
dGVsL2lnYi9pZ2JfbWFpbi5jCisrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9p
Z2JfbWFpbi5jCkBAIC0yMDQ0LDYgKzIwNDQsMjQgQEAgc3RhdGljIHZvaWQgaWdiX2NoZWNrX3N3
YXBfbWVkaWEoc3RydWN0IGlnYl9hZGFwdGVyICphZGFwdGVyKQogCWN0cmxfZXh0ID0gcmQzMihF
MTAwMF9DVFJMX0VYVCk7CiAJY29ubnN3ID0gcmQzMihFMTAwMF9DT05OU1cpOwogCisJLyogQSBj
b3BwZXIgU0ZQIGlzIHJlcG9ydGVkIGFzIGNvcHBlciwgYnV0IGl0IGlzIG9uIHRoZSBTZXJEZXMg
c2lkZSwgc28KKwkgKiBpdCBpcyBhbHJlYWR5IHRoZSBhbHRlcm5hdGUgbWVkaWEuIExlYXZlIGl0
IGFsb25lOiBhIHN3YXAgcmVzZXRzIHRoZQorCSAqIHBvcnQsIHdoaWNoIGZpbmRzIHRoZSBzYW1l
IG1vZHVsZSBhbmQgZW5kcyB1cCBiYWNrIGhlcmUuIFdpdGhvdXQgYQorCSAqIHNpZ25hbCBmb3Ig
YSBmZXcgY2hlY2tzIHRoZSBtb2R1bGUgbWF5IGhhdmUgYmVlbiByZW1vdmVkLCBhbmQgdGhlbgor
CSAqIHRoZSBzd2FwIGlzIHdoYXQgZ2V0cyB1cyBiYWNrIHRvIHRoZSBpbnRlcm5hbCBQSFkuCisJ
ICovCisJaWYgKGh3LT5waHkubWVkaWFfdHlwZSA9PSBlMTAwMF9tZWRpYV90eXBlX2NvcHBlciAm
JgorCSAgICBody0+ZGV2X3NwZWMuXzgyNTc1Lm1vZHVsZV9wbHVnZ2VkKSB7CisJCWlmIChjb25u
c3cgJiBFMTAwMF9DT05OU1dfU0VSREVTRCkgeworCQkJYWRhcHRlci0+Y29wcGVyX3RyaWVzID0g
MDsKKwkJCXJldHVybjsKKwkJfQorCQlpZiAoYWRhcHRlci0+Y29wcGVyX3RyaWVzIDwgNCkgewor
CQkJYWRhcHRlci0+Y29wcGVyX3RyaWVzKys7CisJCQlyZXR1cm47CisJCX0KKwl9CisKIAkvKiBu
ZWVkIHRvIGxpdmUgc3dhcCBpZiBjdXJyZW50IG1lZGlhIGlzIGNvcHBlciBhbmQgd2UgaGF2ZSBm
aWJlci9zZXJkZXMKIAkgKiB0byBnbyB0by4KIAkgKi8KQEAgLTU1ODAsOSArNTU5OCwxMiBAQCBz
dGF0aWMgdm9pZCBpZ2Jfd2F0Y2hkb2dfdGFzayhzdHJ1Y3Qgd29ya19zdHJ1Y3QgKndvcmspCiAJ
CQlsaW5rID0gZmFsc2U7CiAJfQogCi0JLyogRm9yY2UgbGluayBkb3duIGlmIHdlIGhhdmUgZmli
ZXIgdG8gc3dhcCB0byAqLworCS8qIEZvcmNlIGxpbmsgZG93biBpZiB3ZSBoYXZlIGZpYmVyIHRv
IHN3YXAgdG8uIEEgY29wcGVyIFNGUCBpcyBhbHJlYWR5CisJICogdXNpbmcgdGhhdCBzaWRlIG9m
IHRoZSBwb3J0LgorCSAqLwogCWlmIChhZGFwdGVyLT5mbGFncyAmIElHQl9GTEFHX01BU19FTkFC
TEUpIHsKLQkJaWYgKGh3LT5waHkubWVkaWFfdHlwZSA9PSBlMTAwMF9tZWRpYV90eXBlX2NvcHBl
cikgeworCQlpZiAoaHctPnBoeS5tZWRpYV90eXBlID09IGUxMDAwX21lZGlhX3R5cGVfY29wcGVy
ICYmCisJCSAgICAhaHctPmRldl9zcGVjLl84MjU3NS5tb2R1bGVfcGx1Z2dlZCkgewogCQkJY29u
bnN3ID0gcmQzMihFMTAwMF9DT05OU1cpOwogCQkJaWYgKCEoY29ubnN3ICYgRTEwMDBfQ09OTlNX
X0FVVE9TRU5TRV9FTikpCiAJCQkJbGluayA9IDA7CkBAIC01NjAxLDYgKzU2MjIsOCBAQCBzdGF0
aWMgdm9pZCBpZ2Jfd2F0Y2hkb2dfdGFzayhzdHJ1Y3Qgd29ya19zdHJ1Y3QgKndvcmspCiAJCWlm
ICghbmV0aWZfY2Fycmllcl9vayhuZXRkZXYpKSB7CiAJCQl1MzIgY3RybDsKIAorCQkJYWRhcHRl
ci0+Y29wcGVyX3RyaWVzID0gMDsKKwogCQkJaHctPm1hYy5vcHMuZ2V0X3NwZWVkX2FuZF9kdXBs
ZXgoaHcsCiAJCQkJCQkJICZhZGFwdGVyLT5saW5rX3NwZWVkLAogCQkJCQkJCSAmYWRhcHRlci0+
bGlua19kdXBsZXgpOwo=
--00000000000057fd7d0663f86850--
